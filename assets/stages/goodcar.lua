function onCreate()
	makeLuaSprite('sky', 'stages/goodcar/sky', -560.055555555556, -406.333333333333);
	setScrollFactor('sky', 0, 0);
	addLuaSprite('sky', false);
	setObjectOrder('sky', 0);

	--is looping
	makeLuaSprite('trees', 'stages/goodcar/trees', 0, 0);
	setScrollFactor('trees', 0, 0);
	addLuaSprite('trees', false);
	setObjectOrder('trees', 1);

	--is looping
	makeLuaSprite('powerline', 'stages/goodcar/powerline', 0, 100);
	setScrollFactor('powerline', 0, 0);
	addLuaSprite('powerline', false);
	setObjectOrder('powerline', 2);

	makeLuaSprite('car', 'stages/goodcar/car', -622, -286);
	scaleObject('car', 1, 1);
	setScrollFactor('car', 1, 1);
	setObjectOrder('car', 3);

	makeLuaSprite('backSeat', 'stages/goodcar/backSeat', -418.888888888889, 156.6666666666667);
	scaleObject('backSeat', 1, 1);
	setScrollFactor('backSeat', 1, 1);
	setObjectOrder('backSeat', 4);

	setScrollFactor('dadGroup', 1, 1);
	setObjectOrder('dadGroup', 5);

	setScrollFactor('boyfriendGroup', 1, 1);
	setObjectOrder('boyfriendGroup', 6);

	setScrollFactor('gfGroup', 0.95, 0.95);
	setObjectOrder('gfGroup', 7);

	makeLuaSprite('frontSeat', 'stages/goodcar/frontSeat', 924.44444444444, 71.1111111111);
	scaleObject('frontSeat', 1, 1);
	setScrollFactor('frontSeat', 1, 1);
	setObjectOrder('frontSeat', 8);

	makeLuaSprite('rays', 'stages/goodcar/rays', -288.743069795701, -50.983519404572);
	scaleObject('rays', 1, 1);
	setScrollFactor('rays', 1, 1);
	setObjectOrder('rays', 9);

	--doesnt close because moving parts
	--close(true);
end

function onUpdate(elapsed)
	--1/1000 pixel per millisecond
	setProperty('trees.x', getProperty('trees.x') - (1400 * elapsed));
	setProperty('powerline.x', getProperty('powerline.x') - (2600 * elapsed));

	if getProperty('trees.x') < -2130 then 
		setProperty('trees.x', 0);
	end

	if getProperty('powerline.x') < -2400 then 
		setProperty('powerline.x', 0);
	end
end