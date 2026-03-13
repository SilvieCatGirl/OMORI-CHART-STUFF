function onEvent(name, value1, value2)
	if name == 'Bopping HUD' then
		v1 = value1
		v2 = value2
	end
end

function onBeatHit()
	if curBeat % 1 == 0 then
		setProperty('camHUD.y', v1*-5)
		doTweenY('hudY', 'camHUD', 0, 0.15, 'linear')
	end
end