local extent = 20;

function onUpdatePost(e)
    if getProperty("targetCameraEventTween.active") then 
        camPos = {getProperty("camFollow.x"),getProperty("camFollow.y")}
        return
    end
	if getProperty("isCameraOnForcedPos") then return end

    camExtend={0,0}
    for i = 0, 3 do
        if getPropertyFromGroup(mustHitSection and "playerStrums" or "opponentStrums", i, "animation.curAnim.name") == "confirm" then
            local offDir = (i == 0 or i == 2) and -1 or 1
            local dir = (i == 0 or i == 3) and 1 or 2
            if getProperty('isPixelStage') == true then
                camExtend[dir] = extent * offDir;
            else
                camExtend[dir] = extent * offDir;
            end
        end
    end

    setProperty("camFollow.x", camPos[1]+camExtend[1])
    setProperty("camFollow.y", camPos[2]+camExtend[2])
end

function onMoveCamera() camPos = {getProperty("camFollow.x"),getProperty("camFollow.y")} end