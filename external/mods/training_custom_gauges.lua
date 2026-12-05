-- Training-only resource menu. Each definition has an explicit adapter catalog.
local catalog=dofile('external/mods/character_gauges/catalog.lua')
local G={settings={{percent=100,hold=false,rivals=false,resources={}},{percent=100,hold=false,rivals=false,resources={}}}}
umtTrainingGauges=G
local function actor(side,fn)
 local old=id();if not player(side) then return nil end
 local result=fn();playerId(old);return result
end
local function lookup()
 local path=getCharFileName(getSelectNo()):gsub('\\','/'):lower()
 local key=path:match('/chars/(.*)') or path:gsub('^chars/','')
 return catalog[key],key
end
local function target(helperID,fn)
 local old=id();if helperID and not helper(helperID) then return nil end
 local value=fn();playerId(old);return value
end
local function read(r)
 return target(r.helper,function()
  if r.type=='map' then return map(r.index) elseif r.type=='power' then return power() elseif r.type=='fvar' then return fvar(r.index) else return var(r.index) end
 end)
end
local function settings(side)
 if not G.settings[side] then G.settings[side]={percent=100,hold=false,rivals=false,resources={}} end
 return G.settings[side]
end
local function option(side,r)
 local s=settings(side)
 if not s.resources[r.id] then s.resources[r.id]={percent=100,hold=false} end
 return s.resources[r.id]
end
function G.profiles(side)
 return actor(side,function()
  local group=lookup();local result={}
  if not group then return result end
  for _,r in ipairs(group.resources) do
   local maximum=r.maximum and r.maximum() or r.max
   local current=read(r);if current~=nil and r.invert then current=maximum-current end
   local enabled=current~=nil and (not r.enabled or r.enabled())
   result[#result+1]={id=r.id,key=r.key,label=r.label,kind=r.legacyKind or r.id+1000,minimum=r.min or 0,maximum=maximum,current=current or 0,enabled=enabled,discrete=r.discrete,timer=r.timer,adapter=r,group=group.id}
  end
  return result
 end) or {}
end
function G.profile(side)
 local profiles=G.profiles(side);local s=settings(side)
 local index=math.max(1,math.min(#profiles,s.selected or 1));s.selected=index
 return profiles[index]
end
function G.rivalsAvailable(side)
 return actor(side,function() return name():lower()=='kenshironew' and authorName():lower()=='saikei' end)==true
end
local function valueFor(profile,percent)
 local value=profile.minimum+(profile.maximum-profile.minimum)*percent/100
 if profile.discrete or profile.adapter.type=='var' then value=math.floor(value+0.5) end
 return math.max(profile.minimum,math.min(profile.maximum,value))
end
function G.amountLabel(profile,percent)
 if not profile then return 'Not available' end
 if profile.discrete then return tostring(valueFor(profile,percent)) end
 return percent..'%'
end
function G.currentLabel(side)
 local p=G.profile(side);if not p then return 'Not available' end
 if not p.enabled then return 'Inactive' end
 if p.timer then return string.format('%.1fs',p.current/60) end
 if p.discrete then return string.format('%d / %d',p.current,p.maximum) end
 return string.format('%.0f%%',math.max(0,math.min(100,(p.current-p.minimum)/math.max(.00001,p.maximum-p.minimum)*100)))
end
function G.refreshMenu(side)
 if side>2 then return end
 local profiles=G.profiles(side);local p=G.profile(side);local s=settings(side)
 menu['gaugename'..side]=s.selected or 1
 menu.t_valuename['gaugename'..side]={}
 for _,entry in ipairs(profiles) do table.insert(menu.t_valuename['gaugename'..side],{itemname=entry.key,displayname=entry.label}) end
 if not p then menu.t_valuename['gaugename'..side]={{itemname='none',displayname='Not available'}};return end
 local o=option(side,p.adapter);s.percent=o.percent;s.hold=o.hold
 menu['gaugemode'..side]=o.hold and 2 or 1
 menu.t_valuename['gaugelevel'..side]={}
 if p.discrete then
  for n=p.minimum,p.maximum do table.insert(menu.t_valuename['gaugelevel'..side],{itemname=tostring(n),displayname=tostring(n)}) end
  menu['gaugelevel'..side]=valueFor(p,o.percent)-p.minimum+1
 else
  for n=0,100 do table.insert(menu.t_valuename['gaugelevel'..side],{itemname=tostring(n),displayname=n..'%'}) end
  menu['gaugelevel'..side]=o.percent+1
 end
end
function G.select(side,choice)
 local profiles=G.profiles(side);local s=settings(side)
 if type(choice)=='string' then for i,p in ipairs(profiles) do if p.key==choice then choice=i;break end end end
 if type(choice)~='number' or #profiles==0 then return false end
 s.selected=math.max(1,math.min(#profiles,choice));G.refreshMenu(side);return true
end
function G.apply(side,once)
 local profiles=G.profiles(side);local selected=G.profile(side);local s=settings(side)
 actor(side,function()
  mapSet('_umt_rivalsAccess',G.rivalsAvailable(side) and s.rivals and 1 or 0)
  for _,profile in ipairs(profiles) do
   local r=profile.adapter;local o=option(side,r)
   local write=profile.enabled and (o.hold or (once and selected and selected.id==r.id))
   local value=valueFor(profile,o.percent);if r.invert then value=profile.maximum-value end
   local helpers={[0]=true};if r.helper then helpers[r.helper]=true end
   for _,extra in ipairs(r.extras or {}) do if extra.helper then helpers[extra.helper]=true end end
   for helperID in pairs(helpers) do
    target(helperID~=0 and helperID or nil,function()
     mapSet('_umt_cgBridge',profile.group)
     mapSet('_umt_cg'..r.id,value)
     mapSet('_umt_cg'..r.id..'_max',profile.maximum)
     mapSet('_umt_cg'..r.id..'_write',write and 1 or 0)
    end)
   end
  end
 end)
 return selected~=nil and selected.enabled
end
function G.set(side,percent,hold,once)
 local p=G.profile(side);if not p then return false end
 local o=option(side,p.adapter);o.percent=math.max(0,math.min(100,math.floor(percent+0.5)));o.hold=hold==true
 local s=settings(side);s.percent=o.percent;s.hold=o.hold
 G.refreshMenu(side);return G.apply(side,once)
end
function G.setRivals(side,enabled)
 local s=settings(side);s.rivals=enabled==true;menu['gaugerivals'..side]=enabled and 2 or 1
 return G.apply(side,false)
end
function G.release(side)
 for _,o in pairs(settings(side).resources) do o.hold=false end
 G.refreshMenu(side);G.apply(side,false)
end
local sec=motif.pause_menu.training_pause_menu
local at=#sec.menu.itemname_order+1
for i,n in ipairs(sec.menu.itemname_order) do if n=='menutraining_back' then at=i;break end end
local function add(suffix,label) sec.menu.itemname[suffix]=label;table.insert(sec.menu.itemname_order,at,suffix);at=at+1 end
add('menutraining_charactergauges','Character Gauges')
for side=1,2 do
 local side=side;local prefix='menutraining_charactergauges_gaugeside'..side
 add(prefix,'P'..side)
 local keys={name='gaugename'..side,current='gaugecurrent'..side,mode='gaugemode'..side,level='gaugelevel'..side,apply='gaugeapply'..side,max='gaugemax'..side,release='gaugerelease'..side,rivals='gaugerivals'..side,back='gaugeback'..side}
 menu[keys.name]=1;menu[keys.mode]=1;menu[keys.level]=101;menu[keys.rivals]=1
 menu.t_valuename[keys.name]={{itemname='none',displayname='Not available'}}
 menu.t_valuename[keys.mode]={{itemname='normal',displayname='Normal'},{itemname='fixed',displayname='Fixed'}}
 menu.t_valuename[keys.level]={};for n=0,100 do menu.t_valuename[keys.level][n+1]={itemname=tostring(n),displayname=n..'%'} end
 menu.t_valuename[keys.rivals]={{itemname='normal',displayname='Below 30%'},{itemname='always',displayname='Any Life'}}
 menu.t_vardisplay[keys.name]=function() local p=G.profile(side);return p and p.label or 'Not available' end
 menu.t_vardisplay[keys.current]=function() return G.currentLabel(side) end
 menu.t_vardisplay[keys.mode]=function() local p=G.profile(side);return p and option(side,p.adapter).hold and 'Fixed' or 'Normal' end
 menu.t_vardisplay[keys.level]=function() local p=G.profile(side);return G.amountLabel(p,p and option(side,p.adapter).percent or 100) end
 menu.t_vardisplay[keys.rivals]=function() return G.rivalsAvailable(side) and (settings(side).rivals and 'Any Life' or 'Below 30%') or 'Not available' end
 menu.t_itemname[keys.name]=function(t,item,y,move,s)
  if menu.f_valueChanged(t.items[item],s) then G.select(side,menu[keys.name]) end;return true
 end
 menu.t_itemname[keys.current]=function() return true end
 menu.t_itemname[keys.mode]=function(t,item,y,move,s)
  if menu.f_valueChanged(t.items[item],s) then local p=G.profile(side);if p then G.set(side,option(side,p.adapter).percent,menu[keys.mode]==2,false) end end;return true
 end
 menu.t_itemname[keys.level]=function(t,item,y,move,s)
  if menu.f_valueChanged(t.items[item],s) then local p=G.profile(side);if p then local percent=menu[keys.level]-1;if p.discrete then percent=100*percent/math.max(1,p.maximum-p.minimum) end;G.set(side,percent,option(side,p.adapter).hold,false) end end;return true
 end
 menu.t_itemname[keys.apply]=function(t,item,y,move,s) if getInput(-1,s.menu.done.key) then G.apply(side,true) end;return true end
 menu.t_itemname[keys.max]=function(t,item,y,move,s) if getInput(-1,s.menu.done.key) then local p=G.profile(side);if p then G.set(side,100,option(side,p.adapter).hold,true) end end;return true end
 menu.t_itemname[keys.release]=function(t,item,y,move,s) if getInput(-1,s.menu.done.key) then G.release(side) end;return true end
 menu.t_itemname[keys.rivals]=function(t,item,y,move,s) if G.rivalsAvailable(side) and menu.f_valueChanged(t.items[item],s) then G.setRivals(side,menu[keys.rivals]==2) end;return true end
 menu.t_itemname[keys.back]=function(t,item,y,move,s) if getInput(-1,s.menu.done.key) then menu.currentMenu[1]=menu.training.submenu.menutraining.submenu.charactergauges.loop;return false end;return true end
 for _,row in ipairs({{'name','Gauge'},{'current','Current'},{'mode','Mode'},{'level','Level'},{'apply','Apply Level'},{'max','Fill Maximum'},{'release','Release All'},{'rivals','Rivals Access'},{'back','Back'}}) do add(prefix..'_'..keys[row[1]],row[2]) end
end
add('menutraining_charactergauges_gaugesback','Back')
menu.t_itemname.gaugesback=function(t,item,y,move,s) if getInput(-1,s.menu.done.key) then menu.currentMenu[1]=menu.training.submenu.menutraining.loop;return false end;return true end
hook.add('loop#training','umtCustomGauges',function() for side=1,2 do
 local key=actor(side,function() local _,key=lookup();return key end)
 if settings(side).character~=key then settings(side).character=key;settings(side).selected=1;G.refreshMenu(side) end
 G.apply(side,false)
end end)
hook.add('menu.menu.loop','umtCustomGaugeLabels',function()
 if gameMode()~='training' then return end
 for _,item in ipairs(menu.t_vardisplayPointers) do if item.itemname:match('^gauge(name|current|mode|level|rivals)[12]$') or item.itemname:match('^gaugename[12]$') or item.itemname:match('^gaugecurrent[12]$') or item.itemname:match('^gaugemode[12]$') or item.itemname:match('^gaugelevel[12]$') or item.itemname:match('^gaugerivals[12]$') then item.vardisplay=menu.f_vardisplay(item.itemname) end end
end)
local reset=menu.f_trainingReset
menu.f_trainingReset=function(...)
 local ret={reset(...)};for side=1,2 do G.refreshMenu(side);menu['gaugerivals'..side]=settings(side).rivals and 2 or 1;G.apply(side,false) end;return unpack(ret)
end
return G
