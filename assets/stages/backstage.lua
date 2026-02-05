function onCreate()
	makeLuaSprite('curtains', 'stages/backstage/curtains', -1000, -1200);
	setScrollFactor('curtains', 1, 1);
	scaleObject('curtains', 0.9, 0.9);
	makeLuaSprite('floor', 'stages/backstage/floor', -2000, 600);
	setScrollFactor('floor', 1, 1);
	makeLuaSprite('bed', 'stages/backstage/flowerBed', -1000, 700);
	setScrollFactor('bed', 1, 1);
	makeLuaSprite('light', 'stages/backstage/light', -550, -400);
	setScrollFactor('light', 1, 1);
	setObjectOrder('light', 3);
	makeLuaSprite('overlay', 'stages/backstage/egretOverlay', -1200, 1000);
	setScrollFactor('overlay', 2, 2);
	
	addLuaSprite('curtains', false);
	addLuaSprite('floor', false);
	addLuaSprite('bed', false);
	addLuaSprite('light', false);
	addLuaSprite('overlay', true);
	
	

	close(true);
end
