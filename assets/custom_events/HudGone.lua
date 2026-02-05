-- Event notes hooks
function onEvent(name, value1, value2)
	if name == 'HudGone' then
		if value1 == 'start' then
			setProperty('camHUD.visible', false)
		end
		if value1 == 'stop' then
			setProperty('camHUD.visible', true)
		end
	end
end