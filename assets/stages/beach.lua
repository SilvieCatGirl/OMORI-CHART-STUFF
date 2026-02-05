function onCreate()
	makeLuaSprite('sky', 'stages/beach/sky', -470, -400);
	setScrollFactor('sky', 1, 1);
	scaleObject('sky', 1.5, 1.5);
	makeLuaSprite('water', 'stages/beach/water', -470, -400);
	setScrollFactor('water', 1, 1);
	scaleObject('water', 1.5, 1.5)
	makeLuaSprite('ground', 'stages/beach/floor', -470, -400);
	setScrollFactor('ground', 1, 1);
	scaleObject('ground', 1.5, 1.5)
	makeLuaSprite('ball', 'stages/beach/ball', -70, 30);
	setScrollFactor('ball', 1, 1);
	makeLuaSprite('coral', 'stages/beach/coral', -550, -400);
	setScrollFactor('coral', 1.5, 1);
	setGraphicSize('coral', 3300, 1620)
	
	addLuaSprite('sky', false);
	addLuaSprite('water', false);
	addLuaSprite('ground', false);
	addLuaSprite('ball', true);
	addLuaSprite('coral', true);

	close(true);
end