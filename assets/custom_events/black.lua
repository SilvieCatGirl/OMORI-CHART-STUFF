function onCreate()
	makeLuaSprite('whitebg', '', 0, 0)
	setScrollFactor('whitebg', 0, 0)
	makeGraphic('whitebg', 10000, 10000, '000000')
	addLuaSprite('whitebg', true)
	setProperty('whitebg.alpha', 0.000001)
	screenCenter('whitebg', 'xy')
end
function onEvent(n, v1, v2, v3)
	if n == 'black' and string.lower(v1) == 'a' then
		doTweenAlpha('applebadxd69', 'whitebg', 1, v2, 'linear')
		setObjectCamera('whitebg', v3)
	end
	if n == 'black' and string.lower(v1) == 'b' then
		doTweenAlpha('applebadxd', 'whitebg', 0, v2, 'linear')
		setObjectCamera('whitebg', v3)
	end
end