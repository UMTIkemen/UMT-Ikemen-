-- Verified UMT character resource definitions. No character move files are patched.
local function h(helperID,kind,index,fallback)
 local old=id();if helper(helperID) then local value=kind=='fvar' and fvar(index) or var(index);playerId(old);return value end
 return fallback
end
local catalog={}
do local group={id=1,resources={{["key"]="boost",["label"]="Boost",["type"]="fvar",["index"]=2,["max"]=555,["id"]=1,["legacyKind"]=1},{["key"]="stars",["label"]="Enemy Stars",["type"]="fvar",["index"]=1,["max"]=7,["discrete"]=true,["id"]=2},{["key"]="parry",["label"]="Musou Stocks",["type"]="fvar",["index"]=5,["max"]=7,["discrete"]=true,["id"]=3},{["key"]="rivals",["label"]="Rivals Time",["type"]="map",["index"]="MemoriesTimer",["max"]=1200,["timer"]=true,["id"]=4,enabled=function() return map("MemoriesTimer")>0 end}}};
 catalog["kenshironew/kenshironew.def"]=group
 catalog["kenshironew/kenshironew.def"]=group
end
do local group={id=2,resources={{["key"]="boost",["label"]="Boost",["type"]="fvar",["index"]=2,["max"]=555,["id"]=5,["legacyKind"]=1},{["key"]="stars",["label"]="Enemy Stars",["type"]="fvar",["index"]=1,["max"]=7,["discrete"]=true,["id"]=6},{["key"]="install",["label"]="Install Time",["type"]="fvar",["index"]=4,["max"]=1380,["timer"]=true,["id"]=7,maximum=function() return palNo()>9 and 1380 or 1080 end,enabled=function() return fvar(4)>0 end}}};
 catalog["thouther_31/thouther_31.def"]=group
 catalog["thouther_31/thouther_31.def"]=group
end
do local group={id=3,resources={{["key"]="boost",["label"]="Boost",["type"]="var",["index"]=5,["max"]=300,["id"]=8},{["key"]="stars",["label"]="Stars Removed",["type"]="var",["index"]=3,["max"]=7,["discrete"]=true,["id"]=9}}};
 catalog["shuh/shuh.def"]=group
 catalog["shuh/shuh.def"]=group
end
do local group={id=4,resources={{["key"]="spell",["label"]="Spell",["type"]="fvar",["index"]=10,["max"]=2,["legacyKind"]=2,["id"]=10,maximum=function() return var(10)==10 and 1 or var(10)==20 and 1.4 or var(10)==30 and 1.2 or 2 end},{["key"]="spirit",["label"]="Spirit",["type"]="var",["index"]=15,["max"]=125,["id"]=11},{["key"]="occult",["label"]="Occult",["type"]="fvar",["index"]=8,["max"]=1,["id"]=12,enabled=function() return var(10)<10 end}}};
 catalog["yorigami_jyoon&shion/yorigami_jyoon&shion.def"]=group
end
do local group={id=5,resources={{["key"]="teleport",["label"]="Teleport",["type"]="var",["index"]=30,["max"]=75,["id"]=13}}};
 catalog["kuroko_snew/kuroko_snew.def"]=group
end
do local group={id=6,resources={{["key"]="hardluck",["label"]="Hard Luck Time",["type"]="var",["index"]=21,["max"]=1500,["timer"]=true,["id"]=14,enabled=function() return var(12)>0 end},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=15}}};
 catalog["kamijo/kamijo.def"]=group
 catalog["kamijo/kamijo.def"]=group
end
do local group={id=7,resources={{["key"]="hardluck",["label"]="Hard Luck Time",["type"]="var",["index"]=21,["max"]=1500,["timer"]=true,["id"]=16,enabled=function() return var(12)>0 end},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=17}}};
 catalog["kamijo_hood/kamijo_hood.def"]=group
 catalog["kamijo_hood/kamijo_hood.def"]=group
end
do local group={id=8,resources={{["key"]="battery",["label"]="Battery",["type"]="var",["index"]=3,["max"]=1000,["id"]=18},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=19}}};
 catalog["accelerator/accelerator.def"]=group
 catalog["accelerator/accelerator.def"]=group
end
do local group={id=9,resources={{["key"]="battery",["label"]="Battery",["type"]="fvar",["index"]=10,["max"]=2000,["id"]=20,maximum=function() return h(20000,"fvar",10,2000) end}}};
 catalog["s_yuriko/s_yuriko.def"]=group
end
do local group={id=10,resources={{["key"]="darkmatter",["label"]="Dark Matter",["type"]="var",["index"]=50,["max"]=1000,["id"]=21},{["key"]="anger",["label"]="Anger",["type"]="var",["index"]=51,["max"]=1000,["id"]=22},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=23}}};
 catalog["kakineot15/kakineot15.def"]=group
 catalog["kakineot15/kakineot15.def"]=group
end
do local group={id=11,resources={{["key"]="darkmatter",["label"]="Dark Matter",["type"]="var",["index"]=50,["max"]=1000,["id"]=24},{["key"]="anger",["label"]="Anger",["type"]="var",["index"]=51,["max"]=1000,["id"]=25},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=26}}};
 catalog["kakinedm/kakinedm.def"]=group
 catalog["kakinedm/kakinedm.def"]=group
end
do local group={id=12,resources={{["key"]="rampage",["label"]="Rampage Time",["type"]="fvar",["index"]=7,["max"]=900,["timer"]=true,["id"]=27,maximum=function() return var(20)>0 and 900 or 450 end,enabled=function() return fvar(7)>0 end},{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=28}}};
 catalog["junko/junko.def"]=group
 catalog["junko/junko.def"]=group
end
do local group={id=13,resources={{["key"]="gutsblue",["label"]="Blue Guts",["type"]="fvar",["index"]=0,["max"]=50,["id"]=29,maximum=function() return math.max(1,fvar(3)) end},{["key"]="gutsgold",["label"]="Gold Guts",["type"]="fvar",["index"]=1,["max"]=50,["id"]=30,maximum=function() return math.max(1,fvar(3)) end}}};
 catalog["gnh/gnh.def"]=group
end
do local group={id=14,resources={{["key"]="wall",["label"]="Mental Wall",["type"]="var",["index"]=3,["max"]=140,["id"]=31,maximum=function() return math.max(1,fvar(17)) end},{["key"]="screwplus",["label"]="Plus Screw",["type"]="var",["index"]=13,["max"]=1,["discrete"]=true,["id"]=32},{["key"]="screwminus",["label"]="Minus Screw",["type"]="var",["index"]=12,["max"]=1,["discrete"]=true,["id"]=33}}};
 catalog["kumagawa/kumagawa.def"]=group
end
do local group={id=15,resources={{["key"]="leaves",["label"]="Leaves",["type"]="var",["index"]=47,["max"]=4,["discrete"]=true,["id"]=34}}};
 catalog["mamizou_rp/mamizou_rp.def"]=group
end
do local group={id=16,resources={{["key"]="spirit",["label"]="Spirit",["type"]="var",["index"]=54,["max"]=900,["id"]=35,maximum=function() return math.ceil(lifeMax()*.9) end}}};
 catalog["suwako_thiz/suwako_thiz.def"]=group
end
do local group={id=17,resources={{["key"]="spirit",["label"]="Spirit",["type"]="var",["index"]=54,["max"]=900,["id"]=36,maximum=function() return math.ceil(lifeMax()*.9) end}}};
 catalog["yuuka_thiz/yuuka_thiz.def"]=group
end
do local group={id=18,resources={{["key"]="spirit",["label"]="Spirit",["type"]="var",["index"]=54,["max"]=900,["id"]=37,maximum=function() return math.ceil(lifeMax()*.9) end}}};
 catalog["aya_thiz/aya_thiz.def"]=group
end
do local group={id=19,resources={{["key"]="heat",["label"]="Heat",["type"]="var",["index"]=22,["max"]=1000,["id"]=38}}};
 catalog["etomo_shuko_2/etomo_shuko_2.def"]=group
end
do local group={id=20,resources={{["key"]="style",["label"]="Style",["type"]="fvar",["index"]=39,["max"]=600,["id"]=39}}};
 catalog["dante10/dante10.def"]=group
end
do local group={id=21,resources={{["key"]="hope",["label"]="Hope",["type"]="fvar",["index"]=28,["max"]=300,["id"]=40,enabled=function() return fvar(27)>0 end}}};
 catalog["gokuz2/gokuz2.def"]=group
end
do local group={id=22,resources={{["key"]="justice",["label"]="Justice Level",["type"]="var",["index"]=50,["max"]=2100,["id"]=41,enabled=function() return var(49)>0 end},{["key"]="justicetime",["label"]="Justice Time",["type"]="var",["index"]=49,["max"]=1000,["timer"]=true,["id"]=42,enabled=function() return var(49)>0 end}}};
 catalog["ssj_gokuz2/ssj_gokuz2.def"]=group
end
do local group={id=23,resources={{["key"]="zamasu",["label"]="Zamasu",["type"]="var",["index"]=5,["max"]=200,["id"]=43,maximum=function() return var(53)>0 and 400 or 200 end},{["key"]="rage",["label"]="Rage Level",["type"]="var",["index"]=53,["max"]=2100,["id"]=44,enabled=function() return var(53)>0 and var(52)>0 end},{["key"]="ragetime",["label"]="Rage Time",["type"]="var",["index"]=52,["max"]=1000,["timer"]=true,["id"]=45,enabled=function() return var(53)>0 and var(52)>0 end}}};
 catalog["blackz2/blackz2.def"]=group
end
do local group={id=24,resources={{["key"]="lightspeed",["label"]="Lightspeed Dash",["type"]="var",["index"]=2,["max"]=300,["id"]=46},{["key"]="quickness",["label"]="Quickness",["type"]="var",["index"]=52,["max"]=600,["id"]=47,enabled=function() return var(51)>0 end}}};
 catalog["sonicz2i/sonicz2i.def"]=group
end
do local group={id=25,resources={{["key"]="charge",["label"]="Charge",["type"]="fvar",["index"]=13,["max"]=1000,["id"]=48}}};
 catalog["pikachu/pikachu.def"]=group
end
do local group={id=26,resources={{["key"]="reinforce",["label"]="Reinforce",["type"]="fvar",["index"]=15,["max"]=200,["id"]=49,maximum=function() return fvar(16)==3 and 100 or 200 end},{["key"]="reinforcelevel",["label"]="Reinforce Level",["type"]="fvar",["index"]=16,["max"]=3,["min"]=1,["discrete"]=true,["extras"]={{["type"]="fvar",["index"]=15,["value"]="ifelse($value=1,0,100)"}},["id"]=50}}};
 catalog["586_ikumi/586_ikumi.def"]=group
end
do local group={id=27,resources={{["key"]="reinforce",["label"]="Reinforce",["type"]="fvar",["index"]=15,["max"]=200,["id"]=51,maximum=function() return fvar(16)==3 and 100 or 200 end},{["key"]="reinforcelevel",["label"]="Reinforce Level",["type"]="fvar",["index"]=16,["max"]=3,["min"]=1,["discrete"]=true,["extras"]={{["type"]="fvar",["index"]=15,["value"]="ifelse($value=1,0,100)"}},["id"]=52}}};
 catalog["586_sayuri/586_sayuri.def"]=group
end
do local group={id=28,resources={{["key"]="hero",["label"]="HERO",["type"]="var",["index"]=40,["max"]=56,["extras"]={{["type"]="var",["index"]=41,["value"]="ifelse($value>=56,100,$value)"}},["id"]=53}}};
 catalog["muscle power/muscle power.def"]=group
end
do local group={id=29,resources={{["key"]="hotblood",["label"]="Hot Blood",["type"]="var",["index"]=0,["max"]=160,["id"]=54}}};
 catalog["sheen/sheen.def"]=group
end
do local group={id=30,resources={{["key"]="arcana",["label"]="Arcana Available",["type"]="fvar",["index"]=30,["max"]=1,["id"]=55,maximum=function() return math.max(0.001,fvar(31)) end},{["key"]="arcanacap",["label"]="Arcana Capacity",["type"]="fvar",["index"]=31,["max"]=1,["id"]=56}}};
 catalog["ac3-weiss/ac3-weiss.def"]=group
end
do local group={id=31,resources={{["key"]="support",["label"]="Support",["type"]="fvar",["index"]=10,["max"]=64,["id"]=57,maximum=function() return math.max(1,var(42)) end},{["key"]="supportlevel",["label"]="Support Level",["type"]="fvar",["index"]=11,["max"]=100,["id"]=58}}};
 catalog["sanada_yukimura/sanada_yukimura.def"]=group
end
do local group={id=32,resources={{["key"]="support",["label"]="Support",["type"]="fvar",["index"]=10,["max"]=64,["id"]=59,maximum=function() return math.max(1,var(42)) end},{["key"]="supportlevel",["label"]="Support Level",["type"]="fvar",["index"]=11,["max"]=100,["id"]=60}}};
 catalog["date_masamune/date_masamune.def"]=group
end
do local group={id=33,resources={{["key"]="touch",["label"]="Touch",["type"]="var",["index"]=28,["max"]=720,["extras"]={{["type"]="fvar",["index"]=20,["value"]="$value",["helper"]=3000}},["id"]=61},{["key"]="partner",["label"]="Partner",["type"]="var",["index"]=58,["max"]=500,["id"]=62}}};
 catalog["furudo_erika/furudo_erika.def"]=group
end
do local group={id=34,resources={{["key"]="touch",["label"]="Touch",["type"]="var",["index"]=28,["max"]=720,["extras"]={{["type"]="fvar",["index"]=20,["value"]="$value",["helper"]=3000}},["id"]=63},{["key"]="partner",["label"]="Partner",["type"]="var",["index"]=58,["max"]=500,["id"]=64}}};
 catalog["ange/ange.def"]=group
end
do local group={id=35,resources={{["key"]="touch",["label"]="Touch",["type"]="fvar",["index"]=10,["max"]=720,["id"]=65},{["key"]="partner",["label"]="Partner",["type"]="fvar",["index"]=14,["max"]=9999,["id"]=66},{["key"]="meta",["label"]="Meta Time",["type"]="fvar",["index"]=11,["max"]=540,["timer"]=true,["id"]=67,enabled=function() return fvar(11)>0 end}}};
 catalog["dlanoraknox/dlanoraknox.def"]=group
end
do local group={id=36,resources={{["key"]="guard",["label"]="Guard Damage",["type"]="var",["index"]=8,["max"]=5000,["id"]=68}}};
 catalog["enricopucci/enricopucci.def"]=group
end
do local group={id=37,resources={{["key"]="stand",["label"]="Stand",["type"]="var",["index"]=1,["max"]=88,["id"]=69}}};
 catalog["avdol/avdol.def"]=group
end
do local group={id=38,resources={{["key"]="stand",["label"]="Stand",["type"]="fvar",["index"]=2,["max"]=72,["id"]=70}}};
 catalog["chaka/chaka.def"]=group
 catalog["chaka/chaka remap.def"]=group
end
do local group={id=39,resources={{["key"]="stand",["label"]="Stand",["type"]="fvar",["index"]=2,["max"]=72,["id"]=71}}};
 catalog["khan/khan.def"]=group
 catalog["khan/khan remap.def"]=group
end
do local group={id=40,resources={{["key"]="nails",["label"]="Nail Ammo",["type"]="var",["index"]=51,["max"]=100,["id"]=72},{["key"]="tusk",["label"]="Tusk ACT",["type"]="var",["index"]=50,["max"]=4,["min"]=1,["discrete"]=true,["id"]=73}}};
 catalog["johnny/johnny.def"]=group
end
do local group={id=41,resources={{["key"]="charge",["label"]="Charge",["type"]="fvar",["index"]=24,["max"]=299,["extras"]={{["type"]="fvar",["index"]=26,["value"]="$value"}},["id"]=74},{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=75},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=76}}};
 catalog["ods/ods.def"]=group
 catalog["ods/ods.def"]=group
end
do local group={id=42,resources={{["key"]="gems",["label"]="Gem Stocks",["type"]="var",["index"]=48,["max"]=3,["discrete"]=true,["id"]=77}}};
 catalog["lei-lei_p/lei-lei_p.def"]=group
end
do local group={id=43,resources={{["key"]="special",["label"]="Special",["type"]="fvar",["index"]=35,["max"]=3000,["id"]=78}}};
 catalog["ex-aid/ex-aid.def"]=group
end
do local group={id=44,resources={{["key"]="totaldestruction",["label"]="Destruction Time",["type"]="var",["index"]=40,["max"]=480,["timer"]=true,["id"]=79,enabled=function() return var(40)>0 end}}};
 catalog["q/q.def"]=group
 catalog["q/q_cvs2.def"]=group
end
do local group={id=45,resources={{["key"]="burstmode",["label"]="Burst Mode Time",["type"]="var",["index"]=2,["max"]=927,["timer"]=true,["id"]=80,enabled=function() return var(2)>0 end}}};
 catalog["yukari_jm/yukari_jm.def"]=group
end
do local group={id=46,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=81},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=82,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=83,enabled=function() return fvar(35)>0 end}}};
 catalog["jin/jin.def"]=group
end
do local group={id=47,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=84},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=85,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=86,enabled=function() return fvar(35)>0 end}}};
 catalog["bullet/bullet.def"]=group
end
do local group={id=48,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=87},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=88,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=89,enabled=function() return fvar(35)>0 end}}};
 catalog["miyako/miyako.def"]=group
end
do local group={id=49,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=90},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=91,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=92,enabled=function() return fvar(35)>0 end}}};
 catalog["ruby/ruby.def"]=group
end
do local group={id=50,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=93},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=94,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=95,enabled=function() return fvar(35)>0 end}}};
 catalog["akatsuki/akatsuki.def"]=group
end
do local group={id=51,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=96},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=97,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=98,enabled=function() return fvar(35)>0 end}}};
 catalog["mika/mika.def"]=group
end
do local group={id=52,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=99},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=100,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=101,enabled=function() return fvar(35)>0 end}}};
 catalog["kuroko/kuroko.def"]=group
end
do local group={id=53,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=102},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=103,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=104,enabled=function() return fvar(35)>0 end}}};
 catalog["danoel/danoel.def"]=group
end
do local group={id=54,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=105},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=106,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=107,enabled=function() return fvar(35)>0 end}}};
 catalog["susanoo/susanoo.def"]=group
end
do local group={id=55,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=108},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=109,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=110,enabled=function() return fvar(35)>0 end}}};
 catalog["jill/jill.def"]=group
end
do local group={id=56,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=111},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=112,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=113,enabled=function() return fvar(35)>0 end}}};
 catalog["van/van.def"]=group
end
do local group={id=57,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=114},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=115,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=116,enabled=function() return fvar(35)>0 end}}};
 catalog["bowser/bowser.def"]=group
end
do local group={id=58,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=117},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=118,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=119,enabled=function() return fvar(35)>0 end}}};
 catalog["metaknight/metaknight.def"]=group
end
do local group={id=59,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=120},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=121,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=122,enabled=function() return fvar(35)>0 end},{["key"]="zcharge",["label"]="Z-Buster Charge",["type"]="var",["index"]=27,["max"]=140,["id"]=123}}};
 catalog["zero/zero.def"]=group
 catalog["zero/zero.def"]=group
end
do local group={id=60,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=124},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=125,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=126,enabled=function() return fvar(35)>0 end}}};
 catalog["terumi/terumi.def"]=group
end
do local group={id=61,resources={{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["extras"]={{["type"]="var",["index"]=50,["value"]="ifelse($value>=10000,0,var(50))"}},["id"]=127},{["key"]="ultraburst",["label"]="Ultra Burst Time",["type"]="fvar",["index"]=19,["max"]=1200,["timer"]=true,["id"]=128,maximum=function() return 200+lifeMax()-life() end,enabled=function() return fvar(19)>0 end},{["key"]="overheat",["label"]="Overheat Left",["type"]="fvar",["index"]=35,["max"]=960,["timer"]=true,["id"]=129,enabled=function() return fvar(35)>0 end}}};
 catalog["selvaria/selvaria.def"]=group
end
do local group={id=62,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=130},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=131}}};
 catalog["slayer2/slayer2.def"]=group
 catalog["slayer2/slayer2 remap.def"]=group
end
do local group={id=63,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=132},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=133}}};
 catalog["ky_slash/ky_slash.def"]=group
end
do local group={id=64,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=134},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=135}}};
 catalog["sol_b/sol_b.def"]=group
 catalog["sol_b/sol_b remap.def"]=group
end
do local group={id=65,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=136},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=137},{["key"]="coins",["label"]="Coins",["type"]="var",["index"]=36,["max"]=8,["discrete"]=true,["id"]=138}}};
 catalog["joh/joh.def"]=group
 catalog["joh/joh.def"]=group
end
do local group={id=66,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=139},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=140}}};
 catalog["testa/testa.def"]=group
end
do local group={id=67,resources={{["key"]="burst",["label"]="Burst",["type"]="fvar",["index"]=33,["max"]=1.5,["id"]=141},{["key"]="guardbalance",["label"]="Guard Balance",["type"]="var",["index"]=50,["max"]=128,["min"]=-128,["id"]=142}}};
 catalog["pot/pot.def"]=group
end
do local group={id=68,resources={{["key"]="barrier",["label"]="Barrier",["type"]="fvar",["index"]=4,["max"]=10000,["id"]=143},{["key"]="burst",["label"]="Burst",["type"]="var",["index"]=58,["max"]=10000,["id"]=144}}};
 catalog["azrael/azrael.def"]=group
 catalog["azrael/azrael remap.def"]=group
end
do local group={id=69,resources={{["key"]="burst",["label"]="Burst/Hyper",["type"]="var",["index"]=28,["max"]=100,["min"]=1,["id"]=145}}};
 catalog["last_order/last_order.def"]=group
end
do local group={id=70,resources={{["key"]="stun",["label"]="Stun Buildup",["type"]="fvar",["index"]=2,["max"]=64,["id"]=146}}};
 catalog["sf3_ryu/sf3_ryu.def"]=group
end
do local group={id=71,resources={{["key"]="stun",["label"]="Stun Buildup",["type"]="fvar",["index"]=2,["max"]=64,["id"]=147}}};
 catalog["sf3_ken/sf3_ken.def"]=group
end
do local group={id=72,resources={{["key"]="guard",["label"]="Guard",["type"]="var",["index"]=35,["max"]=6000,["id"]=148,maximum=function() return math.max(1,var(32)) end}}};
 catalog["hisui_aacc/hisui_aacc.def"]=group
end
do local group={id=73,resources={{["key"]="guard",["label"]="Guard",["type"]="var",["index"]=35,["max"]=6000,["id"]=149,maximum=function() return math.max(1,var(32)) end}}};
 catalog["len_aacc/len_aacc.def"]=group
end
do local group={id=74,resources={{["key"]="guard",["label"]="Guard",["type"]="fvar",["index"]=4,["max"]=0.5,["id"]=150},{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=151,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvssilber/cvssilber.def"]=group
 catalog["cvssilber/cvssilber.def"]=group
end
do local group={id=75,resources={{["key"]="guarddamage",["label"]="Guard Damage",["type"]="var",["index"]=24,["max"]=250,["id"]=152}}};
 catalog["akatsuki-abk/akatsuki-abk.def"]=group
 catalog["akatsuki-abk/akatsuki-abk remap.def"]=group
end
do local group={id=76,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=153,enabled=function() return var(20)>0 end}}};
 catalog["divinepoison/divinepoison.def"]=group
end
do local group={id=77,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=154,enabled=function() return var(20)>0 end}}};
 catalog["dwskullo/dwskullo.def"]=group
end
do local group={id=78,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=155,enabled=function() return var(20)>0 end}}};
 catalog["sakura/sakura.def"]=group
end
do local group={id=79,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=156,enabled=function() return var(20)>0 end}}};
 catalog["akuma/akuma.def"]=group
end
do local group={id=80,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=157,enabled=function() return var(20)>0 end}}};
 catalog["divineeliza/divineeliza.def"]=group
end
do local group={id=81,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=158,enabled=function() return var(20)>0 end}}};
 catalog["dwsagat/dwsagat.def"]=group
end
do local group={id=82,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=159,enabled=function() return var(20)>0 end}}};
 catalog["dwmai/dwmai.def"]=group
end
do local group={id=83,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=160,enabled=function() return var(20)>0 end}}};
 catalog["elektrosoldat/elektrosoldat.def"]=group
end
do local group={id=84,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=161,enabled=function() return var(20)>0 end}}};
 catalog["mordecai/mordecai.def"]=group
end
do local group={id=85,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=162,enabled=function() return var(20)>0 end}}};
 catalog["gumball/gumball.def"]=group
end
do local group={id=86,resources={{["key"]="maxmode",["label"]="MAX Mode Time",["type"]="var",["index"]=20,["max"]=1000,["timer"]=true,["id"]=163,enabled=function() return var(20)>0 end}}};
 catalog["darwin/darwin.def"]=group
end
do local group={id=87,resources={{["key"]="burstready",["label"]="Burst Ready",["type"]="var",["index"]=14,["max"]=1,["discrete"]=true,["invert"]=true,["id"]=164}}};
 catalog["misakanew/misakanew.def"]=group
end
do local group={id=88,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=165,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvscommando/cvscommando.def"]=group
end
do local group={id=89,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=166,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsvega/cvsvega.def"]=group
end
do local group={id=90,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=167,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsguile/cvsguile.def"]=group
end
do local group={id=91,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=168,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvskarin/cvskarin_bew.def"]=group
end
do local group={id=92,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=169,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsgouki/cvsgouki.def"]=group
end
do local group={id=93,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=170,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsken/cvsken.def"]=group
end
do local group={id=94,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=171,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvssakura_ex/cvssakura_ex.def"]=group
end
do local group={id=95,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=172,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsguy/cvsguy.def"]=group
end
do local group={id=96,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=173,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsjill/cvsjill.def"]=group
end
do local group={id=97,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=174,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsterry/cvsterry.def"]=group
end
do local group={id=98,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=175,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvskyo/cvskyo.def"]=group
end
do local group={id=99,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=176,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsrock/cvsrock.def"]=group
end
do local group={id=100,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=177,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsrugal/cvsrugal.def"]=group
end
do local group={id=101,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=178,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsseriousmrkarate2/cvsseriousmrkarate2.def"]=group
end
do local group={id=102,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=179,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvsyamazaki/cvsyamazaki.def"]=group
end
do local group={id=103,resources={{["key"]="customcombo",["label"]="Custom Combo Time",["type"]="var",["index"]=19,["max"]=3000,["timer"]=true,["id"]=180,enabled=function() return var(16)>0 and var(19)>0 end}}};
 catalog["cvskotaro/cvskotaro.def"]=group
end
do local group={id=104,resources={{["key"]="powermax",["label"]="Power MAX Time",["type"]="fvar",["index"]=2,["max"]=900,["timer"]=true,["id"]=181,enabled=function() return fvar(2)>0 end}}};
 catalog["kyo_ss/nestsstyle_kyo_ss.def"]=group
end
do local group={id=105,resources={{["key"]="powermax",["label"]="Power MAX Time",["type"]="fvar",["index"]=2,["max"]=900,["timer"]=true,["id"]=182,enabled=function() return fvar(2)>0 end}}};
 catalog["geese_ss/geese_ss.def"]=group
end
return catalog
