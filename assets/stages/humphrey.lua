function onCreate()
	setScrollFactor('gfGroup', 0.95, 0.95);
	setProperty('gfGroup.antialiasing', false);
	setObjectOrder('gfGroup', 0);

	makeLuaSprite('purpleback', 'stages/humphrey/purpleback', -515, -377.5);
	scaleObject('purpleback', 1, 1);
	setScrollFactor('purpleback', 1, 1);
	setProperty('purpleback.antialiasing', false);
	setObjectOrder('purpleback', 1);

	makeAnimatedLuaSprite('waterback', 'stages/humphrey/waterback', -497.777777777778, -2.22222222222222);
	scaleObject('waterback', 1, 1);
	addAnimationByPrefix('waterback', 'waterback', 'waterback', 24, true);
	setScrollFactor('waterback', 1, 1);
	setProperty('waterback.antialiasing', false);
	setObjectOrder('waterback', 2);

	makeAnimatedLuaSprite('waterfall', 'stages/humphrey/waterfall', -449.050505050505, 40.3232323232323);
	scaleObject('waterfall', 1, 1);
	addAnimationByPrefix('waterfall', 'waterfall', 'waterfall', 24, true);
	setScrollFactor('waterfall', 1, 1);
	setProperty('waterfall.antialiasing', false);
	setObjectOrder('waterfall', 3);

	makeLuaSprite('cliff', 'stages/humphrey/cliff', 1026.66666666667, 2.22222222222223);
	scaleObject('cliff', 1, 1);
	setScrollFactor('cliff', 1, 1);
	setProperty('cliff.antialiasing', false);
	setObjectOrder('cliff', 4);

	makeLuaSprite('guts', 'stages/humphrey/guts', -266.666666666667, 431.111111111111);
	scaleObject('guts', 1, 1);
	setScrollFactor('guts', 1, 1);
	setProperty('guts.antialiasing', false);
	setObjectOrder('guts', 5);

	makeAnimatedLuaSprite('water', 'stages/humphrey/water', -471.919191919192, 448.484848484848);
	scaleObject('water', 1, 1);
	addAnimationByPrefix('water', 'water', 'water', 24, true);
	setScrollFactor('water', 1, 1);
	setProperty('water.antialiasing', false);
	setObjectOrder('water', 6);

	makeLuaSprite('game', 'stages/humphrey/game', -220, 68.8888888888888);
	scaleObject('game', 1, 1);
	setScrollFactor('game', 1, 1);
	setProperty('game.antialiasing', false);
	setObjectOrder('game', 7);

	makeLuaSprite('ladder', 'stages/humphrey/ladder', 494.166666666667, -38.3333333333333);
	scaleObject('ladder', 1, 1);
	setScrollFactor('ladder', 1, 1);
	setProperty('ladder.antialiasing', false);
	setObjectOrder('ladder', 8);

	makeAnimatedLuaSprite('boat', 'stages/humphrey/boat', 1060, 326.666666666667);
	scaleObject('boat', 1, 1);
	addAnimationByPrefix('boat', 'boat', 'boat', 24, true);
	setScrollFactor('boat', 1, 1);
	setProperty('boat.antialiasing', false);
	setObjectOrder('boat', 9);

	makeLuaSprite('frontGuts', 'stages/humphrey/frontGuts', -173.333333333333, 588.888888888889);
	scaleObject('frontGuts', 1, 1);
	setScrollFactor('frontGuts', 1, 1);
	setProperty('frontGuts.antialiasing', false);
	setObjectOrder('frontGuts', 10);

	makeLuaSprite('ground', 'stages/humphrey/ground', -486.111111111111, 188.333333333333);
	scaleObject('ground', 1, 1);
	setScrollFactor('ground', 1, 1);
	setProperty('ground.antialiasing', false);
	setObjectOrder('ground', 11);

	makeLuaSprite('objects', 'stages/humphrey/objects', -247.5, 760);
	scaleObject('objects', 1, 1);
	setScrollFactor('objects', 1, 1);
	setProperty('objects.antialiasing', false);
	setObjectOrder('objects', 12);

	setScrollFactor('dadGroup', 1, 1);
	setProperty('dadGroup.antialiasing', false);
	setObjectOrder('dadGroup', 13);

	setScrollFactor('boyfriendGroup', 1, 1);
	setProperty('boyfriendGroup.antialiasing', false);
	setObjectOrder('boyfriendGroup', 14);

	close(true);
end