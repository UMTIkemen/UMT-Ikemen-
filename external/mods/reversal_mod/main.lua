local reversal_mod = {}

-- 1. Setup the UI hooks and initialization
function reversal_mod.init()
    if reversal_mod.initialized then return end
    reversal_mod.initialized = true
    local states = gameOption('Common.States')
    local path = 'external/mods/reversal_mod/reversal.zss'
    local found = false
    for _, s in ipairs(states) do if s == path then found = true end end
    if not found then table.insert(states,path); modifyGameOption('Common.States',states) end
    reversal_mod.moves = {{itemname='none',displayname='None',variants={{itemname='none',displayname='None'}},current_variant=1}}
    reversal_mod.triggers = {
        {itemname='none',displayname='None'}, {itemname='wakeup',displayname='Wakeup'},
        {itemname='blockstun',displayname='Blockstun'}, {itemname='hitstun',displayname='Hitstun'},
        {itemname='all',displayname='Any'},
    }
    menu.t_valuename.reversaltrigger = reversal_mod.triggers
    menu.t_valuename.reversalmove = reversal_mod.moves
    menu.reversaltrigger,menu.reversalmove = 1,1
    menu.t_vardisplay.reversaltrigger = function() return reversal_mod.triggers[menu.reversaltrigger or 1].displayname end
    menu.t_vardisplay.reversalmove = function()
        local move=reversal_mod.moves[menu.reversalmove or 1] or reversal_mod.moves[1]
        if move.recording_slot then return 'Rec '..move.recording_slot end
        local label=move.displayname
        return #label>18 and label:sub(1,15)..'...' or label
    end
    local sec = motif.pause_menu.training_pause_menu
    local entries = {'reversaltrigger','reversalmove','dynamiccommandlist'}
    local labels = {'Reversal Trigger','Reversal Move','Auto Command List'}
    local at = #sec.menu.itemname_order+1
    for i,v in ipairs(sec.menu.itemname_order) do if v=='menutraining_back' then at=i;break end end
    for i,name in ipairs(entries) do
        local suffix='menutraining_'..name
        sec.menu.itemname[suffix]=labels[i]
        table.insert(sec.menu.itemname_order,at,suffix);at=at+1
    end
    menu.t_itemname.reversaltrigger = function(t,item,y,move,s)
        menu.f_valueChanged(t.items[item],s)
        return true
    end
    local function makeList(moves,title,selectable,parent)
        local t={title=title,cursorPosY=1,moveTxt=0,item=1,submenu={},items={}}
        for _,m in ipairs(moves) do
            table.insert(t.items,{itemname='reversalvariant',displayname=m.displayname,vardisplay='',selected=false,move=m})
        end
        if #t.items==0 then table.insert(t.items,{itemname='back',displayname='No parsed moves - Back',vardisplay='',selected=false}) end
        t.loop=menu.f_createMenu(t,sec,motif.pausebgdef.trainingpausebgdef,false)
        t.parent,t.selectable=parent,selectable
        return t
    end
    reversal_mod.makeList=makeList
    menu.t_itemname.reversalvariant = function(t,item,y,move,s)
        local m=t.items[item].move
        local variants=m.variants or {m}
        local delta=getInput(-1,s.menu.add.key) and 1 or (getInput(-1,s.menu.subtract.key) and -1 or 0)
        if delta~=0 and #variants>1 then
            m.current_variant=((m.current_variant or 1)-1+delta)%#variants+1
            local v=variants[m.current_variant]
            m.itemname,m.map_name,m.displayname=v.itemname,v.map_name,'< '..v.displayname..' >'
            t.items[item].displayname=m.displayname
        end
        if getInput(-1,s.menu.done.key) then
            if t.selectable then menu.reversalmove=item end
            for _,p in ipairs(menu.t_vardisplayPointers) do
                if p.itemname=='reversalmove' then p.vardisplay=menu.f_vardisplay('reversalmove') end
            end
            menu.currentMenu[1]=t.parent or menu.currentMenu[2]
        end
        return true
    end
    menu.t_itemname.reversalmove = function(t,item,y,move,s)
        if getInput(-1,s.menu.done.key) then
            reversal_mod.refreshRecordings()
            reversal_mod.parentMenu=menu.currentMenu[1]
            local list=makeList(reversal_mod.moves,'Reversal Move',true,reversal_mod.parentMenu)
            list.item=menu.reversalmove or 1
            menu.currentMenu[1]=list.loop
        end
        return true
    end
    menu.t_itemname.dynamiccommandlist = function(t,item,y,move,s)
        if getInput(-1,s.menu.done.key) then
            local selected=start.p[1].t_selected[1]
            local moves=selected and reversal_mod.parseMovesForPlayer(selected.ref) or {}
            for _,m in ipairs(moves) do
                m.current_variant=1
                local v=m.variants[1]
                m.itemname,m.map_name,m.displayname=v.itemname,v.map_name,v.displayname
            end
            local list=makeList(moves,'Auto Command List',false,menu.currentMenu[1])
            menu.currentMenu[1]=list.loop
        end
        return true
    end
    hook.add('launchFight','ReversalModParse',function() if gameMode()=='training' then reversal_mod.parseMoves() end end)
    hook.add('loop#training','ReversalModLoop',function()
        if paused() or main.pauseMenuActive then return end
        if umtTrainingRecorder and umtTrainingRecorder.mode~='idle' then
            local old=id()
            if player(2) then
                reversal_mod.prev_state[2]=stateNo()
                reversal_mod.prev_movetype[2]=moveType()
            end
            playerId(old)
            return
        end
        reversal_mod.logicLoop()
    end)
    local reset=menu.f_trainingReset
    menu.f_trainingReset=function(...)
        menu.reversaltrigger,menu.reversalmove=1,1
        reversal_mod.prev_state={0,0,0,0}
        reversal_mod.prev_movetype={'','','',''}
        return reset(...)
    end
end


function reversal_mod.commandToNumpad(cmd_str)
    local parts = {}
    cmd_str = cmd_str:gsub("%s", "")
    for p in cmd_str:gmatch("([^,]+)") do
        local out_parts = {}
        for sub in p:gmatch("([^+]+)") do
            local is_charge_time = sub:match("^%~%d+")
            local is_release = sub:match("^%~") and not is_charge_time
            local is_strict = sub:match("%$")
            local is_hold = sub:match("/")
            
            local core = sub:gsub("^~%d*", ""):gsub("[%~%$%/]", "")
            local upper_core = core:upper()
            
            local out = core
            local is_dir = false
            
            if upper_core == "D" then out = "2"; is_dir = true
            elseif upper_core == "DF" then out = "3"; is_dir = true
            elseif upper_core == "F" then out = "6"; is_dir = true
            elseif upper_core == "UF" then out = "9"; is_dir = true
            elseif upper_core == "U" then out = "8"; is_dir = true
            elseif upper_core == "UB" then out = "7"; is_dir = true
            elseif upper_core == "DB" then out = "1"; is_dir = true
            elseif upper_core == "B" then
                if core == "b" and not sub:match("%d") then
                    out = "b"
                else
                    out = "4"; is_dir = true
                end
            end
            
            if is_dir then
                if is_charge_time then
                    out = "[" .. out .. "]"
                elseif is_strict then
                    out = "$" .. out
                end
            else
                if is_release or is_charge_time then
                    out = "~" .. out
                elseif is_strict then
                    out = "$" .. out
                end
            end
            
            if out ~= "" then
                table.insert(out_parts, out)
            end
        end
        if #out_parts > 0 then
            table.insert(parts, table.concat(out_parts, "+"))
        end
    end
    return table.concat(parts, "")
end

function reversal_mod.translateAcronyms(str)
    if not str then return str end
    local s = str:upper()
    s = s:gsub("QCFHCB", "23663214")
    s = s:gsub("QCBHCF", "21441236")
    s = s:gsub("QCFQC", "236236")
    s = s:gsub("QCBQC", "214214")
    s = s:gsub("QCFX2", "236236")
    s = s:gsub("QCBX2", "214214")
    s = s:gsub("QCF", "236")
    s = s:gsub("QCB", "214")
    s = s:gsub("HCF", "41236")
    s = s:gsub("HCB", "63214")
    s = s:gsub("RDP", "421")
    s = s:gsub("DP", "623")
    s = s:gsub("CDU", "[2]8")
    return s
end

function reversal_mod.parseMovesForPlayer(ref)
    local char_data = start.f_getCharData(ref)
    if not char_data then return {} end
    
    local def_path = char_data.def
    local cmd_path = nil
    
    local dir = char_data.dir or ""
    if dir ~= "" and not dir:match("[/\\]$") then
        dir = dir .. "/"
    end

    if not def_path and dir ~= "" then
        local files = getDirectoryFiles(dir)
        if type(files) == "table" then
            for _, f in ipairs(files) do
                if f:lower():match("%.def$") then
                    def_path = dir .. f
                    break
                end
            end
        end
    end
    
    if def_path then
        local f_def = io.open(def_path, "r")
        if f_def then
            local in_files = false
            for line_orig in f_def:lines() do
                local line = line_orig
                local comment_pos = line:find(";")
                if comment_pos then line = line:sub(1, comment_pos - 1) end
                line = line:match("^%s*(.-)%s*$")
                local lower_line = line:lower()
                
                if lower_line:match("^%[[^%]]+%]") then in_files = false end
                if lower_line:match("^%[files%]") then in_files = true end
                
                if in_files then
                    local k, v = line:match("^([%w_]+)%s*=%s*(.-)$")
                    if k and v and k:lower() == "cmd" then
                        local base_dir = def_path:match("^(.*[/\\])") or ""
                        cmd_path = base_dir .. v:gsub("\\", "/")
                        break
                    end
                end
            end
            f_def:close()
        end
    end
    
    if not cmd_path then return {} end
    local f = io.open(cmd_path, "r")
    if not f then return {} end
    
    local command_map = {}
    local in_command = false
    local in_state = false
    local current_command_name = nil
    
    local current_state = nil
    local current_commands = {}
    local is_ai = false
    local last_comment = ""
    local current_state_comment = ""
    local seen_states = {}
    local is_disabled = false
    
    local categories = {
        Normal = {},
        Command = {},
        Throw = {},
        Unique = {},
        Special = {}
    }
    
    local function clean_command(c) return c:gsub("[~%$]", "") end
    
    local function flush_state()
        local disabled = is_disabled
        local ai = is_ai
        local state = current_state
        local commands = {}
        for _, c in ipairs(current_commands) do table.insert(commands, c) end
        
        current_state = nil
        current_commands = {}
        is_disabled = false
        is_ai = false
        
        if disabled then return end
        if not state then return end
        
        if in_state and not ai and #commands > 0 then
            if seen_states[state] then return end
            seen_states[state] = true
            
            local base_name = nil
            for _, cmd in ipairs(commands) do
                if not cmd:match("^[Mm]ap%(") then
                    base_name = cmd:gsub("_", " ")
                    break
                end
            end
            if not base_name or base_name == "" then base_name = current_state_comment end
            if not base_name or base_name == "" then base_name = "State " .. state end
            base_name = base_name:gsub("%d+$", ""):gsub("%s+$", "")
            if base_name ~= "" then
                local first_char = base_name:sub(1,1)
                if first_char:match("[a-zA-Z]") then
                    base_name = first_char:upper() .. base_name:sub(2)
                end
            end
            
            local generated_variants = {}
            for _, cmd in ipairs(commands) do
                local map_name = ""
                local v_dir = ""
                local v_btn = ""
                local disp_str = ""
                
                local map_trigger = cmd:match("^[Mm]ap%(([^%)]+)%)")
                if map_trigger then
                    map_name = map_trigger
                    local lower_val = map_trigger:lower()
                    if lower_val == 'a' or lower_val == 'b' or lower_val == 'c' or lower_val == 'x' or lower_val == 'y' or lower_val == 'z' or lower_val == 's' or lower_val:match("^r_") then
                        v_btn = lower_val:gsub("^r_", ""):upper()
                    else
                        v_dir = reversal_mod.translateAcronyms(map_trigger)
                    end
                    disp_str = (v_dir ~= "" and v_dir .. " " or "") .. v_btn
                    if disp_str == "" or disp_str == " " then disp_str = map_trigger end
                    
                    table.insert(generated_variants, {
                        itemname = tostring(state),
                        displayname = base_name .. " [" .. disp_str .. "]",
                        rawcmd = cmd,
                        rawname = base_name,
                        map_name = map_trigger,
                        btn = v_btn,
                        dir = v_dir
                    })
                else
                    local cmd_lower = cmd:lower()
                    local mappings = command_map[cmd_lower] or { reversal_mod.translateAcronyms(cmd) }
                    for _, raw_input in ipairs(mappings) do
                        local cleaned = clean_command(raw_input)
                        local m_dir, m_btn = cleaned:match("^([1-9%[%]~%$]+)([a-zA-Z%+]+)$")
                        local t_dir = ""
                        local t_btn = ""
                        if m_dir and m_btn then
                            t_dir = m_dir
                            t_btn = m_btn:upper()
                        elseif cleaned:match("^[a-zA-Z]$") or cleaned:match("^[a-zA-Z]%+[a-zA-Z]$") or cleaned:match("^[a-zA-Z]%+[a-zA-Z]%+[a-zA-Z]$") then
                            t_btn = cleaned:upper()
                        elseif cleaned:match("^[1-9]+$") then
                            t_dir = cleaned
                        else
                            t_dir = cleaned -- fallback
                        end
                        
                        disp_str = (t_dir ~= "" and t_dir .. " " or "") .. t_btn
                        if disp_str == "" or disp_str == " " then disp_str = cleaned end
                        disp_str = disp_str:match("^%s*(.-)%s*$")
                        
                        table.insert(generated_variants, {
                            itemname = tostring(state),
                            displayname = base_name .. " [" .. disp_str .. "]",
                            rawcmd = cmd,
                            rawname = base_name,
                            map_name = "",
                            btn = t_btn,
                            dir = t_dir
                        })
                    end
                end
            end
            
            local s = tonumber(state) or 0
            local is_throw = (s >= 800 and s <= 899) or base_name:lower():match("throw")
            local is_motion = false
            for _, v in ipairs(generated_variants) do
                if v.dir and #v.dir > 1 and v.dir ~= "66" and v.dir ~= "44" then is_motion = true end
            end
            
            local cat = "Unique"
            if is_throw then cat = "Throw"
            elseif is_motion or s >= 1000 then cat = "Special"
            elseif s >= 200 and s <= 699 then
                local is_cmd_normal = false
                for _, v in ipairs(generated_variants) do if v.dir == "6" or v.dir == "4" or v.dir == "3" or v.dir == "1" then is_cmd_normal = true end end
                if is_cmd_normal then cat = "Command" else cat = "Normal" end
            end
            
            if #generated_variants == 0 then
                table.insert(generated_variants, {
                    itemname = tostring(state),
                    displayname = base_name,
                    rawcmd = "",
                    rawname = base_name,
                    map_name = "",
                    btn = "",
                    dir = ""
                })
            end
            
            for _, v in ipairs(generated_variants) do
                local group_key = base_name
                if cat == "Normal" then
                    group_key = v.btn ~= "" and v.btn or base_name
                elseif cat == "Throw" then
                    group_key = "Throws"
                end
                
                if not categories[cat][group_key] then
                    categories[cat][group_key] = {basename = group_key, variants = {}}
                end
                
                if cat == "Normal" then
                    local prefix = "Standing"
                    local numpad_prefix = ""
                    if s >= 400 and s <= 499 then prefix = "Crouching"; numpad_prefix = "2" end
                    if s >= 600 and s <= 699 then prefix = "Jumping"; numpad_prefix = "8" end
                    v.displayname = prefix .. " " .. group_key .. " [" .. numpad_prefix .. group_key .. "]"
                end
                
                table.insert(categories[cat][group_key].variants, v)
            end
        end
    end
    
    for line_orig in f:lines() do
        local line = line_orig
        local comment_pos = line:find(";")
        if comment_pos then
            local cmt = line:sub(comment_pos + 1):match("^%s*(.-)%s*$")
            if cmt ~= "" and not line:match("^%s*%[") then
                if not cmt:match("^%-%-+$") then
                    local clean_cmt = cmt:gsub("[^%w%s]", ""):match("^%s*(.-)%s*$")
                    if clean_cmt and clean_cmt:match("%a%a") then last_comment = clean_cmt end
                end
            end
            line = line:sub(1, comment_pos - 1)
        end
        
        local lower = line:lower()
        if lower:match("^%s*%[") then
            flush_state()
            current_command_name = nil
            if lower:match("^%s*%[command%]") then in_command = true; in_state = false
            elseif lower:match("^%s*%[statedef %-1") or lower:match("^%s*%[state %-1") then
                in_state = true; in_command = false
                current_state_comment = last_comment; last_comment = ""
            else
                if in_state and lower:match("^%s*%[statedef") then in_state = false end
                in_command = false
            end
        end
        
        if in_command then
            local name = lower:match("^%s*name%s*=%s*\"([^\"]+)\"") or lower:match("^%s*name%s*=%s*([^%s]+)")
            if name then current_command_name = name:lower() end
            local cmd_str = line:match("%s*[cC][oO][mM][mM][aA][nN][dD]%s*=%s*(.+)")
            if current_command_name and cmd_str then
                local new_mapped = reversal_mod.commandToNumpad(cmd_str)
                if not command_map[current_command_name] then command_map[current_command_name] = {} end
                table.insert(command_map[current_command_name], new_mapped)
            end
        end
        
        if in_state then
            if lower:match("^%s*type%s*=%s*null") or lower:match("^%s*triggerall%s*=%s*0") or lower:match("^%s*trigger1%s*=%s*0") then is_disabled = true end
            local val = lower:match("^%s*value%s*=%s*(%d+)")
            if val then current_state = tonumber(val) end
            
            for cmd in lower:gmatch("command%s*=%s*\"([^\"]+)\"") do
                if not cmd:match("^cpu") and not cmd:match("^ai_") then table.insert(current_commands, cmd) end
            end
            for comment_cmd in line_orig:gmatch("[cC][oO][mM][mM][aA][nN][dD]%s*=%s*\"([^\"]+)\"") do
                if not comment_cmd:match("^cpu") and not comment_cmd:match("^ai_") then table.insert(current_commands, comment_cmd) end
            end
            for map_c in line:gmatch("[mM][aA][pP]%(([^%)]+)%)") do
                table.insert(current_commands, "Map(" .. map_c .. ")")
            end
        end
    end
    flush_state()
    f:close()
    
    local final_list = {}
    
    local function add_to_final(cat_dict, prefix, cat_name)
        local sorted_keys = {}
        for k in pairs(cat_dict) do table.insert(sorted_keys, k) end
        table.sort(sorted_keys)
        for _, k in ipairs(sorted_keys) do
            local g = cat_dict[k]
            g.basename = prefix .. (prefix ~= "" and " " or "") .. g.basename
            
            local unique_variants = {}
            local deduped = {}
            for _, v in ipairs(g.variants) do
                local hash = v.displayname
                if cat_name ~= "Normal" and cat_name ~= "Throw" then
                    hash = v.btn
                end
                if not unique_variants[hash] then
                    unique_variants[hash] = true
                    table.insert(deduped, v)
                end
            end
            g.variants = deduped
            
            local all_disp = {}
            for _, v in ipairs(g.variants) do table.insert(all_disp, v.displayname) end
            g.commandlist_string = table.concat(all_disp, " | ")
            
            table.insert(final_list, g)
        end
    end
    
    add_to_final(categories.Normal, "Normal", "Normal")
    add_to_final(categories.Command, "Command", "Command")
    add_to_final(categories.Throw, "", "Throw")
    
    if not categories.Unique["Jump"] then
        categories.Unique["Jump"] = {
            basename = "Jump",
            variants = {
                {itemname = "40", displayname = "Jump [8]", rawcmd = "8", rawname = "Jump Neutral", map_name = "", btn=""},
                {itemname = "41", displayname = "Jump Forward [9]", rawcmd = "9", rawname = "Jump Forward", map_name = "", btn=""},
                {itemname = "42", displayname = "Jump Back [7]", rawcmd = "7", rawname = "Jump Back", map_name = "", btn=""}
            }
        }
    end
    if not categories.Unique["Dash Forward"] then
        categories.Unique["Dash Forward"] = {basename = "Dash Forward", variants = {{itemname = "100", displayname = "Dash Forward [66]", rawcmd = "66", rawname = "Dash Forward", map_name = "", btn=""}}}
    end
    if not categories.Unique["Dash Backward"] then
        categories.Unique["Dash Backward"] = {basename = "Dash Backward", variants = {{itemname = "105", displayname = "Dash Backward [44]", rawcmd = "44", rawname = "Dash Backward", map_name = "", btn=""}}}
    end
    add_to_final(categories.Unique, "Unique", "Unique")
    add_to_final(categories.Special, "", "Special")
    
    return final_list
end


function reversal_mod.refreshRecordings()
    if not umtTrainingRecorder then return end
    umtTrainingRecorder.ensureCharacter()
    for _,move in ipairs(reversal_mod.moves) do
        if move.recording_slot then
            move.displayname='Recording '..umtTrainingRecorder.slotLabel(move.recording_slot)
            move.variants[1].displayname=move.displayname
        end
    end
end

function reversal_mod.parseMoves()
    reversal_mod.moves = {{itemname = 'none', displayname = 'None', current_variant = 1, variants = {{itemname = 'none', displayname = 'None'}}}}
    
    if not start or not start.p[2] or not start.p[2].t_selected then return end
    local ref = start.p[2].t_selected[1].ref
    if not ref then return end
    
    local parsed_moves = reversal_mod.parseMovesForPlayer(ref)
    
    for _, move_group in ipairs(parsed_moves) do
        move_group.current_variant = 1
        move_group.itemname = move_group.variants[1].itemname
        move_group.displayname = move_group.variants[1].displayname
        move_group.map_name = move_group.variants[1].map_name
        
        if #move_group.variants > 1 then
            move_group.displayname = "< " .. move_group.displayname .. " >"
        end
        
        table.insert(reversal_mod.moves, move_group)
    end
    
    for slot=1,5 do
        local label='Recording Slot '..slot
        local item='recording:'..slot
        table.insert(reversal_mod.moves,{itemname=item,displayname=label,recording_slot=slot,current_variant=1,
            variants={{itemname=item,displayname=label,map_name=''}}})
    end
    reversal_mod.refreshRecordings()
    menu.t_valuename.reversalmove = reversal_mod.moves
    menu.reversalmove = 1

    return reversal_mod.moves
end

reversal_mod.prev_state = {0, 0, 0, 0}
reversal_mod.prev_movetype = {"", "", "", ""}

function reversal_mod.logicLoop()
    if roundState() ~= 2 then return end
    if not menu or not menu.t_valuename then return end
    
    local trigger_idx = menu.reversaltrigger or 1
    local move_idx = menu.reversalmove or 1
    
    if trigger_idx <= 1 or move_idx <= 1 then
        return
    end
    
    local trigger = menu.t_valuename.reversaltrigger[trigger_idx].itemname
    local target_stateno = tonumber(menu.t_valuename.reversalmove[move_idx].itemname)
    local target_map = menu.t_valuename.reversalmove[move_idx].map_name
    
    local recording_slot = menu.t_valuename.reversalmove[move_idx].recording_slot
    if not target_stateno and not recording_slot then return end
    
    local oldid = id()
    local p = 2
    if not player(p) then return end
    
    local s = stateNo()
    local m = moveType()
    local c = ctrl()
    
    local should_reverse = false
    
    if trigger == "wakeup" or trigger == "all" then
        if reversal_mod.prev_state[p] == 5120 and (s ~= 5120 and s ~= 5121) then
            should_reverse = true
        end
    end
    
    if trigger == "blockstun" or trigger == "all" then
        if reversal_mod.prev_state[p] >= 150 and reversal_mod.prev_state[p] <= 155 then
            if s == 0 or c == 1 or c == true then
                should_reverse = true
            end
        end
    end
    
    if trigger == "hitstun" or trigger == "all" then
        if reversal_mod.prev_movetype[p] == 'H' and m ~= 'H' then
            -- Disallow hitstun transition directly into wakeup states being counted as hitstun recovery
            if s ~= 5100 and s ~= 5110 and s ~= 5120 then
                should_reverse = true
            end
        end
    end
    
    if should_reverse and recording_slot then
        if umtTrainingRecorder then umtTrainingRecorder.playSlot(recording_slot,true) end
    elseif should_reverse then
        -- Clear all maps associated with the current move group to avoid overlap
        if menu.t_valuename.reversalmove[move_idx].variants then
            for _, variant in ipairs(menu.t_valuename.reversalmove[move_idx].variants) do
                if variant.map_name and variant.map_name ~= "" then
                    mapSet(variant.map_name, 0)
                end
            end
        end
        
        if target_map and target_map ~= "" then
            mapSet(target_map, 1)
            
            local btn_map = {a=1, b=2, c=3, x=4, y=5, z=6, s=7}
            local btn_id = btn_map[target_map:lower()]
            if btn_id then
                mapSet('_reversal_btn', btn_id)
            end
        end
        
        mapSet('_reversal_jump', 0)
        
        -- Override Jump directions
        if target_stateno == 41 then
            mapSet('_reversal_jump', 1)
            target_stateno = 40
        elseif target_stateno == 42 then
            mapSet('_reversal_jump', -1)
            target_stateno = 40
        elseif target_stateno == 40 then
            mapSet('_reversal_jump', 2)
        end
        
        changeState(target_stateno)
    end
    
    if reversal_mod.prev_state[p] == 40 and s ~= 40 then
        mapSet('_reversal_jump', 0)
    end
    
    reversal_mod.prev_state[p] = s
    reversal_mod.prev_movetype[p] = m
    
    playerId(oldid)
end

reversal_mod.init()

return reversal_mod
