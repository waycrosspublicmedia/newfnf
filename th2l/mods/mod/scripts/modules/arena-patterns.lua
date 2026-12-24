local pattern = 0
function onCreate() setVar('patternDiff', 0) end

function hitPattern(id)
	setVar('patternDiff', id)
end

function onStepHit()
	if getVar('stopGame') then return end

	if curStep % 32 == 0 then
		-- s
		if getVar('patternDiff') == 1 then pattern = 1 end
		if getVar('patternDiff') == 2 then pattern = getRandomInt(1,3) end
		if getVar('patternDiff') == 3 then pattern = getRandomInt(2,3) end
		if getVar('patternDiff') == 4 then pattern = getRandomInt(2,4) end

		-- d
		if getVar('patternDiff') == 5 then pattern = getRandomInt(2,5) end
		if getVar('patternDiff') == 6 then pattern = getRandomInt(3,5) end
		if getVar('patternDiff') == 7 then pattern = getRandomInt(5,6) end
		if getVar('patternDiff') == 8 then pattern = getRandomInt(6,8) end

		-- relevant d
		if getVar('patternDiff') == 9 then pattern = getRandomInt(7,9, '8') end
		if getVar('patternDiff') == 10 then pattern = getRandomInt(8,9) end
		if getVar('patternDiff') == 11 then pattern = getRandomInt(8,10) end

		-- third
		if getVar('patternDiff') == 12 then pattern = 11 end
		if getVar('patternDiff') == 13 then pattern = getRandomInt(11,12) end
		if getVar('patternDiff') == 14 then pattern = getRandomInt(12,13) end

		-- quicks
		if getVar('patternDiff') == 15 then pattern = 14 end
		if getVar('patternDiff') == 16 then pattern = 15 end
		if getVar('patternDiff') == 17 then pattern = 16 end
		if getVar('patternDiff') == 18 then pattern = 17 end

		if getRandomBool(40) and getVar('enemyName') == 'angel' then
			pattern = 4878
		end

		-- all random
		if getVar('patternDiff') > 18 then pattern = getRandomInt(2,17) end
	end










	if getVar('stopGame') then return end

	---------------------- CHARGED
	if pattern == 4878 then
		if curStep % (8 * 4) == 0 then triggerEvent('chargedHit') end
		return
	end

	---------------------- SINGLES
	if pattern == 1 then -- single slow
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
	end

	if pattern == 2 then -- single consecutive
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
	end

	if pattern == 3 then -- single triple
		if curStep % (3 * 4) == 0 then triggerEvent('basicHit') end
	end


	---------------------- DOUBLES
	if pattern == 4 then -- s + d
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == (1 * 4) then triggerEvent('doubleHit') end
	end

	if pattern == 5 then -- s consecutive + d
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == (1 * 4) then triggerEvent('doubleHit') end
	end

	if pattern == 6 then -- s + d
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (4 * 4) == (1 * 4) then triggerEvent('doubleHit') end
	end

	if pattern == 7 then -- s consecutive + fast d
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == (1 * 2) then triggerEvent('doubleHit') end
	end

	if pattern == 8 then -- s consecutive + fast d #2
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (4 * 4) == (1 * 2) then triggerEvent('doubleHit') end
	end

	if pattern == 9 then -- relevant pattern #1
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 12 then triggerEvent('doubleHit') end
		if curStep % (8 * 4) == 20 then triggerEvent('basicHit') end
	end

	if pattern == 10 then -- relevant pattern #2
		if curStep % (4 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 8 then triggerEvent('doubleHit') end
	end


	---------------------- THIRD
	if pattern == 11 then -- normal
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 16 then triggerEvent('thirdHit') end
	end

	if pattern == 12 then -- rhythmic
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 8 then triggerEvent('thirdHit') end
	end

	if pattern == 13 then -- rhythmic + d
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 4 then triggerEvent('doubleHit') end
		if curStep % (8 * 4) == 8 then triggerEvent('thirdHit') end
	end



	---------------------- QUICKS
	if pattern == 14 then -- s + quick
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 16 then triggerEvent('quickHit') end
	end

	if pattern == 15 then -- s + d + quick
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 4 then triggerEvent('doubleHit') end
		if curStep % (8 * 4) == 16 then triggerEvent('quickHit') end
	end

	if pattern == 16 then -- t + quick
		if curStep % (8 * 4) == 0 then triggerEvent('thirdHit') end
		if curStep % (8 * 4) == 16 then triggerEvent('quickHit') end
	end

	if pattern == 17 then -- quick triple
		if curStep % (8 * 4) == 0 then triggerEvent('basicHit') end
		if curStep % (8 * 4) == 16 then triggerEvent('quickHit') end
		if curStep % (8 * 4) == 24 then triggerEvent('quickHit') end
	end
end