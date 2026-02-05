-- Event notes hooks
function onEvent(name, value1, value2)
	if name == 'Add Overlay' then
		makeLuaSprite(value1, value1, 0, 0)
		setScrollFactor(value1, value2);
		setProperty(value1.alpha, 0.5);
		setObjectCamera(value1, 'camOTHER')
		addLuaSprite(value1, true)
	end
end