function onCreate()
	setScrollFactor('gfGroup', 0.95, 0.95);
	setProperty('gfGroup.antialiasing', false);
	setObjectOrder('gfGroup', 0);

	makeLuaSprite('sweetstagebg', 'stages/sweetstage/sweetstagebg', -342.5, -125);
	scaleObject('sweetstagebg', 5.7, 5.7);
	setScrollFactor('sweetstagebg', 0.85, 0.95);
	setProperty('sweetstagebg.antialiasing', false);
	setObjectOrder('sweetstagebg', 1);

	setScrollFactor('dadGroup', 1, 1);
	setProperty('dadGroup.antialiasing', false);
	setObjectOrder('dadGroup', 2);

	setScrollFactor('boyfriendGroup', 1, 1);
	setProperty('boyfriendGroup.antialiasing', false);
	setObjectOrder('boyfriendGroup', 3);

	close(true);
end