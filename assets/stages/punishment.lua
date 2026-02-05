local pWidth, pHeight, pOffsetX, pOffsetY
function onCreate()
	makeParallax()
	makeLuaSprite('wall', 'stages/punishment/wall', -350, -100);
	setScrollFactor('wall', 1, 1);
	makeLuaSprite('floor', 'stages/punishment/floor', -350, -100);
	setScrollFactor('floor', 1, 1);
	makeLuaSprite('shelves', 'stages/punishment/shelves', -350, -100);
	setScrollFactor('shelves', 1, 1);
	makeLuaSprite('light', 'stages/punishment/light', -350, -100);
	setScrollFactor('snow', 1, 1);
	makeLuaSprite('overlay', 'stages/punishment/overlay', -350, -100);
	setScrollFactor('overlay', 1, 1);
	
	addLuaSprite('wall', false);
	addLuaSprite('floor', false);
	addLuaSprite('shelves', false);
	addLuaSprite('light', true);
	addLuaSprite('overlay', true);

	--doesnt close script since it has moving parts
	--close(true);
end

function onTweenCompleted(tag)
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

	--Parallax moves only down
	makeLuaSprite('parallaxRed', 'stages/punishment/parallaxRibLarge', pOffsetX, pOffsetY - pHeight);
	setScrollFactor('parallaxRed', 0, 0);
	setGraphicSize('parallaxRed', pWidth * 2, pHeight * 2);
	
	addLuaSprite('parallaxRed', false);

	doTweenY('parallaxMoveY', 'parallaxRed', pOffsetY, 12, 'linear')
end