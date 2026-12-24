offset = 240
function onCreatePost()
	runHaxeCode([[
		for (strum in opponentStrums)
		{
			strum.cameras = [camGame];
			strum.scrollFactor.set(1,1);
		}

		for (note in unspawnNotes)
		{
			if (!note.mustPress)
			{
				note.cameras = [camGame];
				note.scrollFactor.set(1,1);
			}
		};
	]])
			if downscroll then
    	noteTweenDirection('Note0', 0, 90, 1,'linear')
    	noteTweenDirection('Note1', 1, 90, 1,'linear')
    	noteTweenDirection('Note2', 2, 90, 1,'linear')
    	noteTweenDirection('Note3', 3, 90, 1,'linear')
end	
			if not downscroll then
    	noteTweenDirection('Note0', 0, -90, 1,'linear')
    	noteTweenDirection('Note1', 1, -90, 1,'linear')
    	noteTweenDirection('Note2', 2, -90, 1,'linear')
    	noteTweenDirection('Note3', 3, -90, 1,'linear')
			end	

end


function onSongStart()
	runTimer('start',0.5)
				setPropertyFromGroup('strumLineNotes',i,'y',1180)
end

function onUpdate()
	--PLAYER
	setObjectOrder('playerSplashPurpleEnd',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashBlueEnd',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashGreenEnd',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashRedEnd',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashPurpleHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashBlueHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashGreenHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('playerSplashRedHold',getObjectOrder('noteGroup')+1)
	--OPPONENT
	setObjectOrder('opponentSplashPurpleHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('opponentSplashBlueHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('opponentSplashGreenHold',getObjectOrder('noteGroup')+1)
	setObjectOrder('opponentSplashRedHold',getObjectOrder('noteGroup')+1)

	--debugPrint(getPropertyFromGroup('strumLineNotes','4','x'))
end

function onUpdatePost()
end

function onTimerCompleted(tag)
	if tag == 'start' then
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'x',340 + i*offset)
			setPropertyFromGroup('strumLineNotes',i,'scale.x',0.8)
			setPropertyFromGroup('strumLineNotes',i,'scale.y',0.8)
			setPropertyFromGroup('strumLineNotes',i,'alpha',0)
			setObjectOrder('noteGroup',getObjectOrder('bg'))
		end

		for i = 0,getProperty('unspawnNotes.length')-1 do
			if getPropertyFromGroup('unspawnNotes',i,'mustPress') then else
				setPropertyFromGroup('unspawnNotes',i,'scale.x',1)
				setPropertyFromGroup('unspawnNotes',i,'scale.y',1)
				if getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then
					setPropertyFromGroup('unspawnNotes',i,'scale.y',2)
				end
			end
		end

		setObjectOrder('UpperBar(With HUD)',getObjectOrder('noteGroup')-1)
		setObjectOrder('LowerBar(With HUD)',getObjectOrder('noteGroup')-1)
	end
	if tag == 'bum' then
		for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'scale.x',0.8)
			setPropertyFromGroup('strumLineNotes',i,'scale.y',0.8)
			setPropertyFromGroup('strumLineNotes',i,'alpha',1)
			setObjectOrder('noteGroup',getObjectOrder('Fondo'))
		end

		for i = 0,getProperty('unspawnNotes.length')-1 do
			if getPropertyFromGroup('unspawnNotes',i,'mustPress') then else
				setPropertyFromGroup('unspawnNotes',i,'scale.x',1)
				setPropertyFromGroup('unspawnNotes',i,'scale.y',1)
				if getPropertyFromGroup('unspawnNotes',i,'isSustainNote') then
					setPropertyFromGroup('unspawnNotes',i,'scale.y',2)
				end
			end
		end

		setObjectOrder('gaywin',getObjectOrder('noteGroup')-1)
		setObjectOrder('UpperBar(With HUD)',getObjectOrder('noteGroup')-1)
		setObjectOrder('LowerBar(With HUD)',getObjectOrder('noteGroup')-1)
	end
end
function onStepHit()
	if curStep == 1296 then
	runTimer('bum',0.001)
            setPropertyFromGroup('strumLineNotes',0,'x',1000)
            setPropertyFromGroup('strumLineNotes',1,'x',1100)
            setPropertyFromGroup('strumLineNotes',2,'x',1200)
            setPropertyFromGroup('strumLineNotes',3,'x',1300)

	for i =0,3 do
            setPropertyFromGroup('strumLineNotes',i,'y',340 + i*offset)
            setObjectOrder('noteGroup',getObjectOrder('Paredes'))
    end
			if downscroll then
    	noteTweenDirection('Note0', 0, 180, 1,'linear')
    	noteTweenDirection('Note1', 1,180, 1,'linear')
    	noteTweenDirection('Note2', 2, 180, 1,'linear')
    	noteTweenDirection('Note3', 3,180, 1,'linear')
end	
			if not downscroll then
    	noteTweenDirection('Note0', 0, -180, 1,'linear')
    	noteTweenDirection('Note1', 1, -180, 1,'linear')
    	noteTweenDirection('Note2', 2, -180, 1,'linear')
    	noteTweenDirection('Note3', 3, -180, 1,'linear')
			end	

end


	if curStep == 1600 then
	runTimer('start',0.001)
	for i =0,3 do
			setPropertyFromGroup('strumLineNotes',i,'x',340 + i*offset)
				setPropertyFromGroup('strumLineNotes',i,'y',1180)
            setObjectOrder('noteGroup',getObjectOrder('bg'))
    end
	end
			if downscroll then
    	noteTweenDirection('Note0', 0, 90, 1,'linear')
    	noteTweenDirection('Note1', 1, 90, 1,'linear')
    	noteTweenDirection('Note2', 2, 90, 1,'linear')
    	noteTweenDirection('Note3', 3, 90, 1,'linear')
end	
			if not downscroll then
    	noteTweenDirection('Note0', 0, -90, 1,'linear')
    	noteTweenDirection('Note1', 1, -90, 1,'linear')
    	noteTweenDirection('Note2', 2, -90, 1,'linear')
    	noteTweenDirection('Note3', 3, -90, 1,'linear')
			end	
end