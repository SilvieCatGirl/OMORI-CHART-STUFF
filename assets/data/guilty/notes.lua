function onCreate()
	makeLuaSprite('emotionChart', 'emotionChart', 200, 800);
    setObjectCamera('emotionChart', 'other')
    addLuaSprite('emotionChart', true);
	--precache lol
	addCharacterToList('omori-furious', 'dad')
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
end