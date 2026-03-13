function onStepHit()
	if curStep == 10 then --black space set up
	
		makeLuaSprite('EVILDOOR', 'stages/whitespace/EVILDOOR', 500, 210);
		setScrollFactor('EVILDOOR', 0.85, 0.85);
		scaleObject('EVILDOOR', 1.25, 1.25);
		addLuaSprite('EVILDOOR', false);
		doTweenAlpha("EVILDOOR", "EVILDOOR", 0, 0.0001, "linear")
	
		makeLuaSprite('EVILFLOOR', 'stages/whitespace/EVILFLOOR', -650, 600);
		setScrollFactor('EVILFLOOR', 1, 1);
		scaleObject('EVILFLOOR', 1.1, 1.1);
		addLuaSprite('EVILFLOOR', false);
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 0, 0.0001, "linear")
		
		makeLuaSprite('EVILSKETCHBOOK', 'stages/whitespace/EVILSKETCHBOOK', 1165, 700);
		setScrollFactor('EVILSKETCHBOOK', 1, 1);
		scaleObject('EVILSKETCHBOOK', 0.5, 0.5);
		addLuaSprite('EVILSKETCHBOOK', false);
		doTweenAlpha("EVILSKETCHBOOK", "EVILSKETCHBOOK", 0, 0.0001, "linear")
		
		makeLuaSprite('EVILBULB', 'stages/whitespace/EVILBULB', 1000, -220);
		setScrollFactor('EVILBULB', 0.9, 0.9);
		scaleObject('EVILBULB', 0.35, 0.35);
		addLuaSprite('EVILBULB', false);
		doTweenAlpha("EVILBULB", "EVILBULB", 0, 0.0001, "linear")
		
		makeLuaSprite('doors', 'stages/whitespace/doors', -100, 0);
		setScrollFactor('doors', 0.85, 0.85);
		scaleObject('doors', 1.25, 1.25);
		addLuaSprite('doors', false);
		doTweenAlpha("doors", "doors", 0, 0.0001, "linear")
		
		
		--doTweenAlpha("EVILFLOOR", "EVILFLOOR", 1, 10, "linear")
	end
	
	if curStep == 512 then --black space
	
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 1, 0.0001, "linear")
		doTweenAlpha("floor", "floor", 0, 0.0001, "linear")
		doTweenAlpha("lightbulb", "lightbulb", 0, 0.0001, "linear")
		doTweenAlpha("bgWhite", "bgWhite", 0, 0.0001, "linear")
		
		--doTweenAlpha("bgWhite", "bgWhite", 0, 16, "linear")
	end

	if curStep == 640 then --throne
	
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 0, 0.0001, "linear")
		makeParallax()
    	end

	if curStep == 1200 then --backyard
	
		doTweenAlpha("REDSPACEGONE1", "parallaxRed", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE2", "arm1", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE3", "arm2", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE4", "arm3", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE5", "arm4", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE6", "arm5", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE7", "arm6", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE8", "bottom", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE9", "throne", 0, 0.0001, "linear")
		doTweenAlpha("REDSPACEGONE10", "sunny", 0, 0.0001, "linear")
		makeBackYard()
    	end

	if curStep == 1856 then -- throne AGAIN

		doTweenAlpha("REDSPACEAPPEAR1", "parallaxRed", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR2", "arm1", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR3", "arm2", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR4", "arm3", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR5", "arm4", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR6", "arm5", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR7", "arm6", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR8", "bottom", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR9", "throne", 1, 0.0001, "linear")
		doTweenAlpha("REDSPACEAPPEAR10", "sunny", 1, 0.0001, "linear")
		doTweenAlpha("BACKYARDGONE1", "parallaxBlack", 0, 0.0001, "linear")
		doTweenAlpha("BACKYARDGONE2", "aawall", 0, 0.0001, "linear")
		doTweenAlpha("BACKYARDGONE3", "aafloor", 0, 0.0001, "linear")
		doTweenAlpha("BACKYARDGONE4", "aahands", 0, 0.0001, "linear")
		doTweenAlpha("BACKYARDGONE5", "aagrass", 0, 0.0001, "linear")
	end

end

function onTweenCompleted(tag)
	if tag == 'parallaxMoveX' then
		--move left
		setProperty('parallaxRed.x', pOffsetX)
		doTweenX('parallaxMoveX', 'parallaxRed', pOffsetX - pWidth, 12, 'linear')
	end
	if tag == 'parallaxMoveY' then
		--move down
		setProperty('parallaxBlack.y', pOffsetY - pHeight)
		doTweenY('parallaxMoveY', 'parallaxBlack', pOffsetY, 12, 'linear')
	end

	if tag == 'aparallaxMoveX' then
		--move left
		setProperty('parallaxBlack.x', pOffsetX)
		doTweenX('aparallaxMoveX', 'parallaxBlack', pOffsetX - pWidth, 12, 'linear')
	end
	if tag == 'aparallaxMoveX' then
		--move down
		setProperty('parallaxBlack.y', pOffsetY - pHeight)
		doTweenY('aparallaxMoveY', 'parallaxBlack', pOffsetY, 12, 'linear')
	end
	
	--theres a more optimized way to do this but im not not paid to be optimized now am i
	if tag == 'arm1' then
	doTweenAngle('arm1up', 'arm1', -5, 8, 'sineInOut')
	end
	if tag == 'arm1up' then
	doTweenAngle('arm1', 'arm1', 5, 8, 'sineInOut')
	end
	if tag == 'arm2' then
	doTweenAngle('arm2up', 'arm2', -5, 8, 'sineInOut')
	end
	if tag == 'arm2up' then
	doTweenAngle('arm2', 'arm2', 5, 8, 'sineInOut')
	end
	if tag == 'arm3' then
	doTweenAngle('arm3up', 'arm3', -5, 8, 'elasticInOut')
	end
	if tag == 'arm3up' then
	doTweenAngle('arm3', 'arm3', 5, 8, 'elasticInOut')
	end
	if tag == 'arm4' then
	doTweenAngle('arm4up', 'arm4', -5, 8, 'bounceInOut')
	end
	if tag == 'arm4up' then
	doTweenAngle('arm4', 'arm4', 5, 8, 'bounceInOut')
	end
	if tag == 'arm5' then
	doTweenAngle('arm5up', 'arm5', -5, 8, 'elasticInOut')
	end
	if tag == 'arm5up' then
	doTweenAngle('arm5', 'arm5', 5, 8, 'elasticInOut')
	end
	if tag == 'arm6' then
	doTweenAngle('arm6up', 'arm6', -5, 8, 'bounceInOut')
	end
	if tag == 'arm6up' then
	doTweenAngle('arm6', 'arm6', 5, 8, 'bounceInOut')
	end
end

function makeParallax()
	--This is assuming the sprite already is tiled to 2x2
	--remember this var is already inversed 1/x
	local zoomOffset = 2
	pWidth = screenWidth * zoomOffset * 1.5
	pHeight = screenHeight * zoomOffset * 1.5
	pOffsetX = screenWidth * zoomOffset * -0.25
	pOffsetY = screenHeight * zoomOffset * -0.25

	--the fucking arms
	makeLuaSprite('arm1', 'stages/throne/arm1', -1000, -400)
	setScrollFactor('arm1', .6, .6);
	setGraphicSize('arm1', 1400, 1400);
	doTweenAngle('arm1', 'arm1', 5, 8, 'sineInOut')
	
	makeLuaSprite('arm2', 'stages/throne/arm2', 900, -500)
	setScrollFactor('arm2', .6, .6);
	setGraphicSize('arm2', 1400, 1400);
	doTweenAngle('arm2', 'arm2', 5, 8, 'sineInOut')
	
	makeLuaSprite('arm3', 'stages/throne/arm3', -1000, -1000)
	setScrollFactor('arm3', .5, .5);
	setGraphicSize('arm3', 1400, 1400);
	doTweenAngle('arm3', 'arm3', 5, 8, 'elasticInOut')
	
	makeLuaSprite('arm4', 'stages/throne/arm4', -1400, 600)
	setScrollFactor('arm4', .7, .7);
	setGraphicSize('arm4', 2000, 800);
	doTweenAngle('arm4', 'arm4', 5, 8, 'bounceInOut')
	
	makeLuaSprite('arm5', 'stages/throne/arm5', 900, -1000)
	setScrollFactor('arm5', .5, .5);
	setGraphicSize('arm5', 1400, 1400);
	doTweenAngle('arm5', 'arm5', 5, 8, 'elasticInOut')
	
	makeLuaSprite('arm6', 'stages/throne/arm6', 900, 0)
	setScrollFactor('arm6', .7, .7);
	setGraphicSize('arm6', 1400, 1400);
	doTweenAngle('arm6', 'arm6', 5, 8, 'bounceInOut')
	
	--the rest of the stage
	makeLuaSprite('parallaxRed', 'stages/throne/parallaxRedLarge', pOffsetX, pOffsetY - pHeight);
	setScrollFactor('parallaxRed', 0, 0);
	setGraphicSize('parallaxRed', pWidth * 2, pHeight * 2);
	makeLuaSprite('bottom', 'stages/throne/bottom', -1280, 900);
	setScrollFactor('bottom', 1, 1);
	makeLuaSprite('throne', 'stages/throne/throne', -100, 150);
	setScrollFactor('throne', 1, 1);
	setGraphicSize('throne', 1500, 1500);
	makeAnimatedLuaSprite('sunny', 'stages/throne/stressedSunny', 300, 405);
	setScrollFactor('sunny', 1, 1);
	setGraphicSize('sunny', 300, 450);
	addAnimationByPrefix('sunny', 'idle', 'idle', 24, true);
	setObjectOrder('sunny', 1)
	objectPlayAnimation('sunny', 'idle', true);

	
	addLuaSprite('parallaxRed', false);
	addLuaSprite('arm3', false);
	addLuaSprite('arm1', false);
	addLuaSprite('arm4', false);
	addLuaSprite('arm5', false);
	addLuaSprite('arm2', false);
	addLuaSprite('arm6', false);
	addLuaSprite('bottom', false);
	addLuaSprite('throne', false);
	addLuaSprite('sunny', false);

	--doTweenX('parallaxMoveX', 'parallaxRed', pOffsetX - pWidth, 12, 'linear')
	doTweenY('parallaxMoveY', 'parallaxRed', pOffsetY, 12, 'linear')
end

function makeBackYard()

	makeLuaSprite('aawall', 'stages/backyard/wall', -650, -250);
	setScrollFactor('aawall', 1, 1);
	scaleObject('aawall', 1.25, 1.25);
	makeLuaSprite('aafloor', 'stages/backyard/floor', -650, -250);
	setScrollFactor('aafloor', 1, 1);
	scaleObject('aafloor', 1.25, 1.25);
	makeLuaSprite('aahands', 'stages/backyard/hands', -650, -250);
	setScrollFactor('aahands', 1, 1);
	scaleObject('aahands', 1.25, 1.25);
	makeLuaSprite('aagrass', 'stages/backyard/grass', -650, -250);
	setScrollFactor('aagrass', 1, 1);
	scaleObject('aagrass', 1.25, 1.25);
	makeLuaSprite('parallaxBlack', 'stages/backyard/bgRemina', pOffsetX, pOffsetY - pHeight);
	setScrollFactor('parallaxBlack', 0, 0);
	setGraphicSize('parallaxBlack', pWidth * 2, pHeight * 2);

	addLuaSprite('parallaxBlack', false);
	addLuaSprite('aawall', false);
	addLuaSprite('aafloor', false);
	addLuaSprite('aahands', true);
	addLuaSprite('aagrass', true);


	--This is assuming the sprite already is tiled to 2x2
	--remember this var is already inversed 1/x
	local zoomOffset = 1.5
	pWidth = screenWidth * zoomOffset * 1.5
	pHeight = screenHeight * zoomOffset * 1.5
	pOffsetX = screenWidth * zoomOffset * -0.25
	pOffsetY = screenHeight * zoomOffset * -0.25

	doTweenX('aparallaxMoveX', 'parallaxBlack', pOffsetX - pWidth, 12, 'linear')
	doTweenY('aparallaxMoveY', 'parallaxBlack', pOffsetY, 12, 'linear')

end