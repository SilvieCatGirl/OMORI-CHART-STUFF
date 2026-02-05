function onEvent(name, v1, v2)
	if name == 'everythingGone' then
		if v1 == 'start' then
			setProperty('camHUD.visible', false)
			setProperty('camGame.visible', false)
		end
		if v1 == 'stop' then
			setProperty('camHUD.visible', true)
			setProperty('camGame.visible', true)
		end
	end
end