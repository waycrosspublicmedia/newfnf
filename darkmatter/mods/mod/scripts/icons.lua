local scale=1
local iconBeat=1
local iconBeatoff=0
local icons={}
function onBeatHit() if curBeat % iconBeat==iconBeatoff then portIconBop() end end
function makeIcon(tag,char,id)
 if icons[tag] then callMethod('uiGroup.remove',{instanceArg(tag),true});removeLuaSprite(tag,true) end
 local icon=getProperty(char..'.healthIcon');icons[tag]=icon
 makeAnimatedLuaSprite(tag,'icons/icon-'..icon,0,0)
 addAnimationByIndicesLoop(tag,'idle','icon-'..icon,'0,1,2,3,4,5',24)
 addAnimationByIndicesLoop(tag,'lose','icon-'..icon,'6,7,8,9,10,11',24)
 playAnim(tag,'idle',true)
 callMethod('uiGroup.insert',{id,instanceArg(tag)})
 setObjectCamera(tag,'hud');setProperty(tag..'.alpha',healthBarAlpha);setProperty(tag..'.visible',not hideHud)
 if tag=='icP1' then setProperty(tag..'.flipX',true) end
end
function onCreatePost()
 makeIcon('icP1','boyfriend',2);makeIcon('icP2','dad',5)

end
function onEvent(n,v1,v2)
 if n=='Icon Beat Interval' then iconBeat=math.max(1,tonumber(v1) or 1);iconBeatoff=tonumber(v2) or 0 end
 if n=='Icon Bop' then portIconBop() end
end
