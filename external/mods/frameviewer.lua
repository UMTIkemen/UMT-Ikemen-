local meter=require('external.mods.frameviewer.framemeter')
meter.init()
local enabled=true
menu.framemeter=1
menu.t_valuename.framemeter={{itemname='on',displayname='On'},{itemname='off',displayname='Off'}}
menu.t_vardisplay.framemeter=function() return enabled and 'On' or 'Off' end
menu.t_itemname.framemeter=function(t,item,y,move,sec)
    if menu.f_valueChanged(t.items[item],sec) then
        enabled=menu.framemeter==1
        if enabled then meter.init() end
    end
    return true
end
local sec=motif.pause_menu.training_pause_menu
local at=#sec.menu.itemname_order+1
for i,name in ipairs(sec.menu.itemname_order) do if name=='menutraining_back' then at=i;break end end
sec.menu.itemname.menutraining_framemeter='Frame Meter'
table.insert(sec.menu.itemname_order,at,'menutraining_framemeter')
hook.add('loop#training','SF6FrameMeterDraw',function()
    if not enabled then return end
    if not paused() and not main.pauseMenuActive then meter.update() end
    meter.draw()
end)
local reset=menu.f_trainingReset
menu.f_trainingReset=function(...)
    meter.init()
    local ret={reset(...)}
    menu.framemeter=enabled and 1 or 2
    return unpack(ret)
end
