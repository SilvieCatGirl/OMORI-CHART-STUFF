local pWidth, pHeight, pOffsetX, pOffsetY
function onCreate()
	
	--local zoomOffset = 2

	makeLuaSprite('EVILFLOOR', 'stages/whitespace/EVILFLOOR', -650, 600);
	setScrollFactor('EVILFLOOR', 1, 1);
	scaleObject('EVILFLOOR', 1.1, 1.1);
	addLuaSprite('EVILFLOOR', false);

	makeLuaSprite('bgWhite', 'stages/alterspace/bgWhite', -800, -400);
	setScrollFactor('bgWhite', 0, 0);
	
	makeLuaSprite('floor', 'stages/alterspace/floor', -650, 600);
	setScrollFactor('floor', 1, 1);
	scaleObject('floor', 1.1, 1.1);
	
	makeLuaSprite('lightbulb', 'stages/alterspace/lightbulb', 1000, -220);
	setScrollFactor('lightbulb', 0.9, 0.9);
	scaleObject('lightbulb', 0.35, 0.35);
	
	addLuaSprite('bgWhite', false);
	addLuaSprite('floor', false);
	addLuaSprite('lightbulb', false);
end