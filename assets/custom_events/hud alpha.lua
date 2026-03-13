function onEvent(n, v1, v2, v3)
	if n == 'hud alpha' and v3 == '' then
		setProperty('camHUD.alpha', v1)
	end
	if n == 'hud alpha' and v3 == 'tween' then
		doTweenAlpha('FFFUCK', 'camHUD', v1, v2, 'sineInOut');
	end
end