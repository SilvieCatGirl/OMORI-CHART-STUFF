function onEvent(name, value1, value2, value3)
	if name == 'Silliness Calm Moment' and value1 == '' then
		setShaderFloat('building', 'brightness', '-75')
		setShaderFloat('ceiling', 'brightness', '-75')
		setShaderFloat('lighting', 'brightness', '-75')
        	setShaderFloat('boyfriend', 'brightness', '-205')
        	setShaderFloat('dad', 'brightness', '-125')
        	setShaderFloat('dad', 'lightOpacity', '1')
        	setShaderFloat('boyfriend', 'lightOpacity', '1')
		setProperty('skyd.alpha', 1)
		setProperty('sky.alpha', 0)
	end
	if name == 'Silliness Calm Moment' and value1 == 'rs' then
		setShaderFloat('building', 'brightness', '-75')
		setShaderFloat('ceiling', 'brightness', '-75')
		setShaderFloat('lighting', 'brightness', '-75')
        	setShaderFloat('boyfriend', 'brightness', '-105')
        	setShaderFloat('dad', 'brightness', '-125')
        	setShaderFloat('dad', 'lightOpacity', '1')
        	setShaderFloat('boyfriend', 'lightOpacity', '1')
		setProperty('skyd.alpha', 1)
		setProperty('sky.alpha', 0)
	end
end