function onCreate() 
	makeLuaSprite('park','stages/farawaypark/parkbg', -100, -150)
	scaleObject('park',1,1)
	setScrollFactor('park',0.5,0.5)
--	updateHitbox('park')
	addLuaSprite('park',false)
	
	makeAnimatedLuaSprite('goons','stages/farawaypark/background goons', 220, 170)
	scaleObject('goons',1,1)
	setScrollFactor('goons',0.6,0.6)
	setProperty('goons.antialiasing', false);
	addAnimationByPrefix('goons', 'background goons left', 'background goons left', 24, false);
	addAnimationByPrefix('goons', 'background goons right', 'background goons right', 24, false);
	objectPlayAnimation('goons', 'background goons left', true);
	addLuaSprite('goons',false)
	
	makeLuaSprite('barup','',-34.95,-90.95)
	makeGraphic('barup',1348.9,211,'000000')
	addLuaSprite('barup',true)
    setScrollFactor('barup',0,0)
    setObjectCamera('barup','hud')

	makeLuaSprite('bardown','',-26,630.45)
	makeGraphic('bardown',1348.9,211,'000000')
	addLuaSprite('bardown',true)
    setScrollFactor('bardown',0,0)
    setObjectCamera('bardown','hud')
	close(true)
end