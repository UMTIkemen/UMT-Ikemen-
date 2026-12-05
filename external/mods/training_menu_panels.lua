-- Keep custom training submenus readable above character-specific HUDs.
local panel=rectNew()
local function find(t,loop)
    if not t then return nil end
    if t.loop==loop then return t end
    for _,child in pairs(t.submenu or {}) do local found=find(child,loop);if found then return found end end
end
hook.add('menu.menu.loop','umtTrainingMenuPanels',function()
    if gameMode()~='training' or not menu.currentMenu then return end
    local training=menu.training and menu.training.submenu.menutraining
    if not training then return end
    local current=menu.currentMenu[1]
    local t=find(training.submenu.recordings,current) or find(training.submenu.charactergauges,current)
    if not t then return end
    local m=motif.pause_menu.training_pause_menu.menu
    local coord=m.item.localcoord or {320,240}
    local visible=math.min(#t.items,m.window.visibleitems>0 and m.window.visibleitems or #t.items)
    rectSetLocalcoord(panel,coord[1],coord[2])
    rectSetWindow(panel,math.max(4,m.pos[1]-10),4,math.min(coord[1]-4,m.pos[1]+m.item.value.offset[1]+10),m.pos[2]+(visible-1)*m.item.spacing[2]+18)
    rectSetColor(panel,8,12,28)
    rectSetAlpha(panel,255,0)
    rectSetLayerno(panel,1)
    rectDraw(panel)
end)
