function onCreate()
	
	makeLuaSprite('bgWhite', 'stages/whitespace/bgWhite', -10000, -5000);
	setScrollFactor('bgWhite', 0, 0);
	scaleObject('bgWhite', 100, 100);

	makeLuaSprite('door', 'stages/whitespace/door', 500, 210);
	setScrollFactor('door', 0.85, 0.85);
	scaleObject('door', 1.25, 1.25);
	
	makeLuaSprite('floor', 'stages/whitespace/floor', -650, 600);
	setScrollFactor('floor', 1, 1);
	scaleObject('floor', 1.1, 1.1);
	
	makeLuaSprite('tissue', 'stages/whitespace/tissue', 1475, 775);
	setScrollFactor('tissue', 1.2, 1.2);
	scaleObject('tissue', 0.6, 0.6);
	
	makeLuaSprite('sketchbook', 'stages/whitespace/sketchbook', 1165, 700);
	setScrollFactor('sketchbook', 1, 1);
	scaleObject('sketchbook', 0.5, 0.5);
	
	makeLuaSprite('shade', 'stages/whitespace/shade', 947, 85);
	setScrollFactor('shade', 0.9, 0.9);
	scaleObject('shade', 0.4, 0.9);
	
	makeLuaSprite('lightbulb', 'stages/whitespace/lightbulb', 1000, -220);
	setScrollFactor('lightbulb', 0.9, 0.9);
	scaleObject('lightbulb', 0.35, 0.35);
	
	makeAnimatedLuaSprite('mewo', 'stages/whitespace/mewo', -200, 800);
	setScrollFactor('mewo', 1.15, 1.15);
	addAnimationByPrefix('mewo', 'idle', 'idle', 24, true);
	setObjectOrder('mewo', 3)
	objectPlayAnimation('mewo', 'idle', true);
	
	addLuaSprite('bgWhite', false);
	addLuaSprite('door', false);
	addLuaSprite('floor', false);
	addLuaSprite('tissue', false);
	addLuaSprite('sketchbook', false);
	addLuaSprite('shade', false);
	addLuaSprite('lightbulb', false);
	addLuaSprite('mewo', false);
end