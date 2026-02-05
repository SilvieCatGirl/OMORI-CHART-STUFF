function onEvent(name, value1)
	if name == 'HideHud' then
		setProperty('camHUD.alpha', 0.000000001);
		setProperty('strumHUD.visible', false);
	end
	if value1 == 'ass' then
		setProperty('camHUD.visible', true);
		setProperty('strumHUD.visible', true);
	end
end
