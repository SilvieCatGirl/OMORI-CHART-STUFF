local pWidth, pHeight, pOffsetX, pOffsetY
function onCreate()
	makeParallax()

	--doesnt close script since it has moving parts
	--close(true);
end

function onTweenCompleted(tag)
	if tag == 'parallaxMoveX' then
		--move left
		setProperty('parallaxRed.x', pOffsetX)
		doTweenX('parallaxMoveX', 'parallaxRed', pOffsetX - pWidth, 12, 'linear')
	end
	if tag == 'parallaxMoveY' then
		--move down
		setProperty('parallaxRed.y', pOffsetY - pHeight)
		doTweenY('parallaxMoveY', 'parallaxRed', pOffsetY, 12, 'linear')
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