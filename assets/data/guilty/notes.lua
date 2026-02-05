local altAmount = 1
local shakeDad = false
local shakePow = 0
local shaking = false
local defaultNotePos = {}
local allowEndShit = false
local pWidth, pHeight, pOffsetX, pOffsetY --doing stages IN THE MODCHART is fucking insane. what the fuck.

local allowCountdown = false
local songStarted = false

function onCreate()
	makeLuaSprite('emotionChart', 'emotionChart', 200, 800);
    setObjectCamera('emotionChart', 'other')
    addLuaSprite('emotionChart', true);
	--precache lol
	addCharacterToList('omori-furious', 'dad')
end

function onStartCountdown()
	-- Block the first countdown and start a timer of 0.8 seconds to play the dialogue
	if not allowCountdown and isStoryMode and not seenCutscene then
		setProperty('inCutscene', true);
		runTimer('startDialogue', 0.8);
		allowCountdown = true;
		return Function_Stop;
	end
	return Function_Continue;
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'startDialogue' then -- Timer completed, play dialogue
		startDialogue('dialogue', 'noAudio');
	end

	for i = 0, 7 do
		if tag == "fullSpin"..i then
			noteTweenAngle("fullSpinNote"..i, i, 360, 0.5, 'cubeInOut')
		end
	end
end

-- Dialogue (When a dialogue is finished, it calls startCountdown again)
function onNextDialogue(count)
	-- triggered when the next dialogue line starts, 'line' starts with 1
end

function onSkipDialogue(count)
	-- triggered when you press Enter and skip a dialogue line that was still being typed, dialogue line starts with 1
end

function onSongStart()	
	songStarted = true
	for i = 0,7 do 
        x = getPropertyFromGroup('strumLineNotes', i, 'x')
 
        y = getPropertyFromGroup('strumLineNotes', i, 'y')
 
        table.insert(defaultNotePos, {x,y})
    end
end

function onUpdate(elapsed)
	if songStarted then
		if shakePow > 0 then
			sussy = 7
			if shakeDad then
				sussy = 3
			end

			for i=0,sussy do
				setPropertyFromGroup('strumLineNotes', i, 'x', defaultNotePos[i + 1][1] + math.random(-shakePow, shakePow))
				setPropertyFromGroup('strumLineNotes', i, 'y', defaultNotePos[i + 1][2] + math.random(-shakePow, shakePow))
			end
			shaking = true
		elseif shaking == true then
			resetPos()
			shaking = false
		end
	end
end

function onBeatHit()
	--fade back
	if curBeat == 60 then
		doTweenAlpha("cam", "camHUD", 1, 1, "linear")
	end
end

function onStepHit()

	if curStep == 76 then
	doTweenY('emotionChart Tween', 'emotionChart', 30, 2, 'cubeOut')
	doTweenAlpha("cam", "camHUD", 0.3, 1, "linear")
	end
	
	if curStep == 232 then
	doTweenY('emotionChart Tween', 'emotionChart', -800, 2, 'cubeOut')
	end
	
	
	--beat before annoy
    if curStep >= 432 and curStep % 8 == 0 and curStep < 560 then
		bump(10, 0.1)
    end
	
	--note 560 568 576 584 fast 580-583 every 32
	if curStep >= 560 and curStep < 800 then
		-- quarter way of forth beat is stuttering for a quarter length
		thing = (curStep - 560) % 32
		if thing >= 20 and thing < 24 then
			rapid(thing - 20)
		end
		
		-- bump every minim except 4th
		if thing == 0 or thing == 8 or thing == 16 then
			bump(12, 0.08)
		end
	end
	
	--800 is the short voice break
	if curStep == 800 then
		spinNote()
	end
	
	--note 816, 822 Tresillo pattern without ends except omori side on 4th repetition, up to 1072, harder beats
	if curStep >= 816 and curStep < 1072 then
		thing2 = (curStep - 816) % 16
		if thing2 == 0 or thing2 == 6 then
			bump(20, 0.06)
		end
		if thing2 == 12 then
			altTween(20)
		end
	end
	
	--1072 to 1328 every 64 step bump
	if curStep >= 1072 and (curStep - 1072) % 64 == 0 and curStep < 1328 then
		bump(20, 1.6)
	end

	if curStep >= 1408 and (curStep - 1408) % 32 == 0 and curStep < 1648 then
		bump(15, 1)
	end

	--1664 hard drop with 4 step break at 1792, 1828, 1860 (actulaly 6), and 1892 scream
	if curStep >= 1664 and curStep % 4 == 0 and curStep < 1936 
	and curStep ~= 1792 and curStep ~= 1828 and curStep ~= 1850 and curStep ~= 1892 then
		bump(25, 0.05)
	end
	
	if curStep == 1792 or curStep == 1828 then --silence breaks --also excuse to correct back arrows lol
		shakePow = 5
	elseif curStep == 1795 or curStep == 1831 then
		shakePow = 0
	end

	if curStep == 1860 then --scream break pog!!
		shakePow = 10
	elseif curStep == 1866 then
		shakePow = 0
	end

	if curStep == 1892 then --scream break
		shakePow = 16
	elseif curStep == 1895 then
		shakePow = 0
	end

	if curStep >= 1936 and curStep < 1984 then --gradual shake before end drop
		shakePow = shakePow + 0.2
	end

	--1984 (the funny book) end of drop with bell
	if curStep == 1984 then
		shakePow = 0
		bump(25, 2)
	end

	--2224 My Time part, 2777 final note
	if curStep == 3344 then --set up
		shakePow = 1
		shakeDad = true
	end
	
	if curStep >= 3344 and curStep < 3498 then --slowly shake more on omori side
		shakePow = shakePow + 0.15
	end
	
    if curStep == 2777 then --slight less shake so it doesnt look to jarring at silent part
    	shakePow = 2
    end
end

function bump(gap,delay) 
	for i = 0, 7 do
		amountX = gap * ((i % 4) - 1.5)
		setPropertyFromGroup('strumLineNotes', i, 'x', defaultNotePos[i + 1][1] + amountX)
		noteTweenX("bumpIn"..i, i, defaultNotePos[i + 1][1], delay, 'quadOut')
	end
end

function rapid(id)
	for i = 0, 1 do
		ii = (id + (i * 4)) --dad and bf (add 4)
		setPropertyFromGroup('strumLineNotes', ii, 'y', defaultNotePos[ii + 1][2] - 20)
		noteTweenY("tweenYIn"..ii, ii, defaultNotePos[ii + 1][2], 0.1, 'cubeIn')
	end
end

function spinNote()
	for i = 0, 7 do
		runTimer("fullSpin"..i, i/30, 1)
	end
end

function altTween(amount)
	for i = 0, 7 do
		altStuff = ((amount * 2 * (i % 2)) - amount) * altAmount
		setPropertyFromGroup('strumLineNotes', i, 'y', defaultNotePos[i + 1][2] + altStuff)
		noteTweenY("tweenYIn"..i, i, defaultNotePos[i + 1][2], 0.1, 'cubeIn')
	end
	altAmount = -altAmount
end

function resetPos()
	for i = 0, 7 do
		setPropertyFromGroup('strumLineNotes', i, 'x', defaultNotePos[i + 1][1])
		setPropertyFromGroup('strumLineNotes', i, 'y', defaultNotePos[i + 1][2])
	end
end

function shakeNote(toShake, amount)
	if toShake then
		shake = true
		shakePow = amount
	else
		shake = false
		resetPos()
	end
end