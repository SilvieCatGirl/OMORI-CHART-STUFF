local pWidth, pHeight, pOffsetX, pOffsetY
function onCreate()
	makeParallax()
	makeLuaSprite('wall', 'stages/backyard/wall', -350, -100);
	setScrollFactor('wall', 1, 1);
	makeLuaSprite('floor', 'stages/backyard/floor', -350, -100);
	setScrollFactor('floor', 1, 1);
	makeLuaSprite('hands', 'stages/backyard/hands', -350, -100);
	setScrollFactor('hands', 1, 1);
	makeLuaSprite('grass', 'stages/backyard/grass', -350, -100);
	setScrollFactor('grass', 1, 1);
	
	addLuaSprite('wall', false);
	addLuaSprite('floor', false);
	addLuaSprite('hands', true);
	addLuaSprite('grass', true);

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
end

function makeParallax()
	--This is assuming the sprite already is tiled to 2x2
	--remember this var is already inversed 1/x
	local zoomOffset = 1.5
	pWidth = screenWidth * zoomOffset * 1.5
	pHeight = screenHeight * zoomOffset * 1.5
	pOffsetX = screenWidth * zoomOffset * -0.25
	pOffsetY = screenHeight * zoomOffset * -0.25

	makeLuaSprite('parallaxRed', 'stages/backyard/bgRemina', pOffsetX, pOffsetY - pHeight);
	setScrollFactor('parallaxRed', 0, 0);
	setGraphicSize('parallaxRed', pWidth * 2, pHeight * 2);
	
	addLuaSprite('parallaxRed', false);

	doTweenX('parallaxMoveX', 'parallaxRed', pOffsetX - pWidth, 12, 'linear')
	doTweenY('parallaxMoveY', 'parallaxRed', pOffsetY, 12, 'linear')
end