ag = 30

local modcharts = true
local defaultX = {}
local defaultY = {}

function onCreatePost()
    for strum = 0,7 do
        table.insert(defaultX,getPropertyFromGroup('strumLineNotes',strum,'x'))
        table.insert(defaultY,getPropertyFromGroup('strumLineNotes',strum,'y'))
    end
end

function onEvent(name, value1, value2)
	if name == 'NoteTweest' then
noteTweenAngle("kkkk", 0, -ag, 0.05, 'linear')
noteTweenAngle("tttt", 3, ag, 0.05, 'linear')

noteTweenAngle("iiii", 4, -ag, 0.05, 'linear')
noteTweenAngle("yyyy", 7, ag, 0.05, 'linear')

ag = -ag

setPropertyFromGroup('strumLineNotes',0,'x',getPropertyFromGroup('strumLineNotes',0,'x')-30)
noteTweenX('noteTweenX'..0, 0, defaultX[(0%4) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',1,'x',getPropertyFromGroup('strumLineNotes',1,'x')-12)
noteTweenX('noteTweenX'..1, 1, defaultX[(1%4) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',2,'x',getPropertyFromGroup('strumLineNotes',2,'x')+12)
noteTweenX('noteTweenX'..2, 2, defaultX[(2%4) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',3,'x',getPropertyFromGroup('strumLineNotes',3,'x')+30)
noteTweenX('noteTweenX'..3, 3, defaultX[(3%4) + 1], 0.4, 'sineInOut')


setPropertyFromGroup('strumLineNotes',4,'x',getPropertyFromGroup('strumLineNotes',4,'x')-30)
noteTweenX('noteTweenX'..4, 4, defaultX[(4%8) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',5,'x',getPropertyFromGroup('strumLineNotes',5,'x')-12)
noteTweenX('noteTweenX'..5, 5, defaultX[(5%8) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',6,'x',getPropertyFromGroup('strumLineNotes',6,'x')+12)
noteTweenX('noteTweenX'..6, 6, defaultX[(6%8) + 1], 0.4, 'sineInOut')
setPropertyFromGroup('strumLineNotes',7,'x',getPropertyFromGroup('strumLineNotes',7,'x')+30)
noteTweenX('noteTweenX'..7, 7, defaultX[(7%8) + 1], 0.4, 'sineInOut')
	end
end

function onTweenCompleted(name)
if name == 'kkkk' then
noteTweenAngle("kkkk2", 0, 0, 0.8, 'cubeOUT')
noteTweenAngle("pppp2", 2, 0, 0.8, 'cubeOUT')
noteTweenAngle("iiii2", 4, 0, 0.8, 'cubeOUT')
noteTweenAngle("uuuu2", 6, 0, 0.8, 'cubeOUT')
noteTweenAngle("ññññ2", 1, 0, 0.8, 'cubeOUT')
noteTweenAngle("tttt2", 3, 0, 0.8, 'cubeOUT')
noteTweenAngle("oooo2", 5, 0, 0.8, 'cubeOUT')
noteTweenAngle("yyyy2", 7, 0, 0.8, 'cubeOUT')
end
end