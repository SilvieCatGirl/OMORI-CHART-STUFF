function onCreate()
	makeLuaSprite('basilbg', 'stages/church/bgBasil', -350, -100);
	setScrollFactor('basilbg', 1, 1);
	makeLuaSprite('church', 'stages/church/mainbg', -350, -300);
	setScrollFactor('church', 1, 1);
	makeLuaSprite('bush', 'stages/church/bush', -350, -100);
	setScrollFactor('bush', 1, 1);
	makeLuaSprite('snow', 'stages/church/snow', -350, -300);
	setScrollFactor('snow', 1, 1);
	makeLuaSprite('statues', 'stages/church/statues', -350, -100);
	setScrollFactor('statues', 1, 1);
	makeLuaSprite('statueSNOW', 'stages/church/snowstatue', -350, -100);
	setScrollFactor('statueSNOW', 1, 1);
	makeAnimatedLuaSprite('ace', 'stages/church/aceBop', 1150, 120);
	setScrollFactor('ace', 1, 1);
	addAnimationByPrefix('ace', 'bop', 'idle', 24, true);
	objectPlayAnimation('ace', 'bop', true);
	
	addLuaSprite('basilbg', false);
	addLuaSprite('ace', false);
	addLuaSprite('church', false);
	addLuaSprite('bush', false);
	addLuaSprite('snow', false);
	addLuaSprite('statues', false);
	addLuaSprite('statueSNOW', false);

	close(true);
end