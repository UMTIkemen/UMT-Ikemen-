-- Counter Hit mode marks an otherwise idle training dummy as attacking.
-- Characters with their own counter-hit detection can observe MoveType=A.
local enabled=false
menu.counterhit=1
menu.t_valuename.counterhit={{itemname='off',displayname='Off'},{itemname='on',displayname='On'}}
menu.t_vardisplay.counterhit=function() return enabled and 'On' or 'Off' end
local function apply()
    local old=id()
    if player(2) then mapSet('_umt_counterHitMode',enabled and 1 or 0) end
    playerId(old)
end
menu.t_itemname.counterhit=function(t,item,y,move,sec)
    if menu.f_valueChanged(t.items[item],sec) then enabled=menu.counterhit==2;apply() end
    return true
end
local sec=motif.pause_menu.training_pause_menu
local at=#sec.menu.itemname_order+1
for i,name in ipairs(sec.menu.itemname_order) do if name=='menutraining_back' then at=i;break end end
sec.menu.itemname.menutraining_counterhit='Counter Hit'
table.insert(sec.menu.itemname_order,at,'menutraining_counterhit')
hook.add('loop#training','umtCounterHitMode',apply)
local reset=menu.f_trainingReset
menu.f_trainingReset=function(...)
    local ret={reset(...)}
    menu.counterhit=enabled and 2 or 1
    apply()
    return unpack(ret)
end
