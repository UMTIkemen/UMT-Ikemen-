-- UMT: five persistent input recordings per opponent character definition.
local R = {frames={}, slots={{},{},{},{},{}}, slot=1, mode='idle', cursor=1, limit=3600, wait=0}
umtTrainingRecorder=R
local keys={'U','D','B','F','a','b','c','x','y','z','s','d','w'}
local function onPlayer(n,fn)
    local old=id()
    if player(n) then fn() end
    playerId(old)
end
local function setMaps(mode,mask)
    onPlayer(1,function() mapSet('_umt_recordFreeze',mode==1 and 1 or 0) end)
    onPlayer(2,function()
        mapSet('_umt_recordMode',mode);mapSet('_umt_recordInput',mask or 0)
        if mode~=0 then setAILevel(0);mapSet('_iksys_trainingDummyControl',2) end
    end)
end
local function identity()
    local selected=start.p[2] and start.p[2].t_selected and start.p[2].t_selected[1]
    if selected then
        local data=start.f_getCharData(selected.ref)
        local def=data and data.def or getCharFileName(selected.ref)
        if def and def~='' then return def:gsub('\\','/'):lower() end
    end
    local value
    onPlayer(2,function() value='fallback/'..name()..'/'..authorName() end)
    return value
end
local function filename(key)
    local h1,h2=0,0
    for i=1,#key do h1=(h1*31+key:byte(i))%4294967296;h2=(h2*131+key:byte(i))%4294967296 end
    local label=(key:match('([^/]+)%.def$') or 'opponent'):gsub('[^%w_-]','_'):sub(1,48)
    return string.format('save/training_recordings/%s_%010.0f%010.0f.txt',label,h1,h2)
end
local function loadSlots()
    R.slots={{},{},{},{},{}}
    local f=io.open(R.path,'r')
    if not f then return end
    local version,key=f:read('*l'),f:read('*l')
    if version=='UMT_RECORDINGS_V1' and key==R.character then
        for slot=1,5 do
            local line=f:read('*l') or ''
            local frames,valid={},true
            if #line>R.limit*6 then valid=false end
            if valid then
                for token in line:gmatch('[^,]+') do
                    local mask=tonumber(token)
                    if not mask or mask~=math.floor(mask) or mask<0 or mask>8191 or #frames>=R.limit then valid=false;break end
                    frames[#frames+1]=mask
                end
            end
            if valid then R.slots[slot]=frames else R.notice='Invalid saved slot '..slot end
        end
    else R.notice='Recording file identity/version mismatch' end
    f:close()
end
local function saveSlots()
    local temp=R.path..'.tmp'
    local f,err=io.open(temp,'w')
    if not f then R.notice='SAVE FAILED: '..tostring(err);return false end
    local ok,writeErr=f:write('UMT_RECORDINGS_V1\n',R.character,'\n')
    for i=1,5 do
        if ok then ok,writeErr=f:write(table.concat(R.slots[i],','),'\n') end
    end
    local closed,closeErr=f:close()
    if not ok or not closed then R.notice='SAVE FAILED: '..tostring(writeErr or closeErr);return false end
    local renamed,renameErr=os.rename(temp,R.path)
    if not renamed then R.notice='SAVE FAILED: '..tostring(renameErr);return false end
    R.notice='Saved slot '..R.slot
    return true
end
function R.stop()
    if R.mode=='record' then
        if #R.frames>0 then R.slots[R.slot]=R.frames;saveSlots()
        else R.frames=R.slots[R.slot] end -- An empty/cancelled take preserves the old slot.
    end
    setMaps(0,0)
    if R.savedDummy then
        menu.dummycontrol=R.savedDummy
        onPlayer(2,function()
            setAILevel(menu.dummycontrol==2 and menu.ailevel or 0)
            mapSet('_iksys_trainingDummyControl',menu.dummycontrol-1)
        end)
    end
    R.savedDummy=nil
    R.mode,R.cursor,R.wait,R.playFrames='idle',1,0,nil
end
function R.ensureCharacter()
    local key=identity()
    if not key then return false end
    if key~=R.character then
        R.stop()
        R.character,R.path,R.slot,R.notice=key,filename(key),1,nil
        loadSlots();R.frames=R.slots[1];menu.recordingslot=1
    end
    return true
end
function R.slotLabel(slot)
    local frames=R.slots[slot] or {}
    return 'Slot '..slot..(#frames==0 and ' (Empty)' or ' ('..#frames..' frames)')
end
function R.selectSlot(slot)
    if not R.ensureCharacter() then return end
    slot=math.max(1,math.min(5,math.floor(slot)))
    R.stop();R.slot=slot;menu.recordingslot=slot;R.frames=R.slots[slot];R.notice=nil
end
local function available()
    return gameMode()=='training' and player(1) and player(2) and R.ensureCharacter()
end
local function begin(mode,delay)
    R.stop()
    R.savedDummy=menu.dummycontrol;menu.dummycontrol=3
    R.source=getRemapInput(1)
    R.mode,R.cursor,R.wait,R.lastTick=mode,1,delay or 30,nil
    setMaps(mode=='record' and 1 or 2,0)
end
function R.record()
    if not available() then return end
    if R.mode=='record' then R.stop();return end
    begin('record');R.frames={};R.notice=nil
end
function R.playSlot(slot,immediate,looped)
    if not available() then return false end
    R.stop()
    local frames=R.slots[slot]
    if not frames or #frames==0 then R.notice='Slot '..slot..' is empty';return false end
    begin(immediate and 'reversal' or (looped and 'loop' or 'play'),immediate and 0 or 30)
    R.playFrames=frames
    if immediate then
        -- No ready countdown for reversals; avoid advancing twice if hook order changes.
        setMaps(2,frames[1]);R.cursor=2;R.lastTick=gameTime()
    end
    return true
end
function R.play(looped)
    if not available() then return end
    R.playSlot(R.slot,false,looped)
end
local function sample()
    local right=facing()==1
    local mask=0
    for i,key in ipairs(keys) do
        local raw=key
        if key=='B' then raw=right and 'L' or 'R' elseif key=='F' then raw=right and 'R' or 'L' end
        if getInputTime(R.source,raw)>0 then mask=mask+2^(i-1) end
    end
    return mask
end
local function makeLabel(y)
    local label=textImgNew()
    textImgSetFont(label,fontNew(gameOption('Debug.Font')))
    textImgSetLocalcoord(label,640,480)
    textImgSetScale(label,0.5,0.5)
    textImgSetPos(label,320,y)
    textImgSetAlign(label,0)
    return label
end
local statusLabel,helpLabel=makeLabel(94),makeLabel(108)
local function draw()
    if main.pauseMenuActive or paused() then return end
    local count=#(R.slots[R.slot] or {})
    local status='Slot '..R.slot..'/5: '..(count==0 and 'Empty' or count..'f saved')
    if R.wait>0 then status=status..' | READY '..math.ceil(R.wait/6)/10
    elseif R.mode=='record' then status='Slot '..R.slot..'/5 | RECORDING '..#R.frames..'/'..R.limit
    elseif R.mode~='idle' then status=status..' | '..R.mode:upper()..' '..math.min(R.cursor,#R.playFrames)..'/'..#R.playFrames
    elseif R.notice and R.notice:match('^SAVE FAILED') then status=status..' | SAVE FAILED' end
    textImgSetText(statusLabel,'DUMMY: '..status)
    textImgDraw(statusLabel)
    textImgSetText(helpLabel,'Ctrl+F7 Record/Stop   Ctrl+F8 Play   Ctrl+F9 Loop')
    textImgDraw(helpLabel)
end
hook.add('loop#training','umtRecorder',function()
    local old=id()
    if not player(2) or not R.ensureCharacter() then playerId(old);return end
    if roundState()~=2 then if R.mode~='idle' then R.stop() end;playerId(old);return end
    draw()
    if paused() or main.pauseMenuActive then playerId(old);return end
    local tick=gameTime()
    if tick==R.lastTick then playerId(old);return end
    R.lastTick=tick
    if R.mode~='idle' then
        menu.dummycontrol=3;setAILevel(0);mapSet('_iksys_trainingDummyControl',2)
        if R.wait>0 then R.wait=R.wait-1;setMaps(R.mode=='record' and 1 or 2,0)
        elseif R.mode=='record' then
            if #R.frames>=R.limit then R.stop()
            else local mask=sample();R.frames[#R.frames+1]=mask;setMaps(1,mask) end
        else
            if R.cursor>#R.playFrames then if R.mode=='loop' then R.cursor=1 else R.stop() end end
            if R.mode~='idle' then setMaps(2,R.playFrames[R.cursor]);R.cursor=R.cursor+1 end
        end
    end
    playerId(old)
end)
local actions={
    recorddummy={'Record / Overwrite Slot',function() R.record() end},
    playdummy={'Play Slot Once',function() R.play(false) end},
    loopdummy={'Loop Slot',function() R.play(true) end},
    stopdummy={'Stop / Save Recording',function() R.stop() end},
}
for name,entry in pairs(actions) do
    local action=entry[2]
    menu.t_itemname[name]=function(t,item,y,move,sec)
        if getInput(-1,sec.menu.done.key) then action();menu.pauseExitDelay=gameOption('Input.PauseExitDelay') end
        return true
    end
end
menu.recordingslot=1
menu.t_valuename.recordingslot={}
for i=1,5 do menu.t_valuename.recordingslot[i]={itemname=tostring(i),displayname='Slot '..i} end
local function slotValue()
    local n=#(R.slots[R.slot] or {})
    return R.slot..'/5 '..(n==0 and 'Empty' or n..'f')
end
menu.t_vardisplay.recordingslot=function() R.ensureCharacter();return slotValue() end
menu.t_itemname.recordingslot=function(t,item,y,move,sec)
    R.ensureCharacter()
    if menu.f_valueChanged(t.items[item],sec) then R.selectSlot(menu.recordingslot) end
    t.items[item].vardisplay=slotValue()
    return true
end
local sec=motif.pause_menu.training_pause_menu
local at=#sec.menu.itemname_order+1
for i,name in ipairs(sec.menu.itemname_order) do if name=='menutraining_back' then at=i;break end end
sec.menu.itemname.menutraining_recordings='Recordings'
table.insert(sec.menu.itemname_order,at,'menutraining_recordings');at=at+1
for _,name in ipairs({'recordingslot','recorddummy','playdummy','loopdummy','stopdummy'}) do
    local suffix='menutraining_recordings_'..name
    sec.menu.itemname[suffix]=name=='recordingslot' and 'Slot' or actions[name][1]
    table.insert(sec.menu.itemname_order,at,suffix);at=at+1
end
sec.menu.itemname.menutraining_recordings_recordingsback='Back'
table.insert(sec.menu.itemname_order,at,'menutraining_recordings_recordingsback')
menu.t_itemname.recordingsback=function(t,item,y,move,s)
    if getInput(-1,s.menu.done.key) then
        menu.currentMenu[1]=menu.training.submenu.menutraining.loop
        return false
    end
    return true
end
hook.add('menu.menu.loop','umtRecordingSlotLabels',function()
    if gameMode()~='training' or not R.ensureCharacter() then return end
    for _,item in ipairs(menu.t_vardisplayPointers) do
        if item.itemname=='recordingslot' then item.vardisplay=slotValue() end
    end
end)
addHotkey('F7',true,false,false,false,false,'umtTrainingRecorder.record()')
addHotkey('F8',true,false,false,false,false,'umtTrainingRecorder.play(false)')
addHotkey('F9',true,false,false,false,false,'umtTrainingRecorder.play(true)')
local reset=menu.f_trainingReset
menu.f_trainingReset=function(...)
    R.stop();R.character=nil;R.lastTick=nil
    local ret={reset(...)}
    R.ensureCharacter()
    return unpack(ret)
end
local fight=start.f_game
start.f_game=function(...)
    local ret={fight(...)};R.stop();return unpack(ret)
end
return R
