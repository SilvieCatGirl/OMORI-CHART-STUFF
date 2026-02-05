function onCreate()
	makeLuaSprite('sticker1', 'transitionSwag/stickers-set-1/silvieSticker1', 0, 0)
	addLuaSprite('sticker1', true)
	setProperty('sticker1.alpha', 0.000001)
	screenCenter('sticker1', 'xy')
	makeLuaSprite('sticker2', 'transitionSwag/stickers-set-1/silvieSticker2', 0, 0)
	addLuaSprite('sticker2', true)
	setProperty('sticker2.alpha', 0.000001)
	screenCenter('sticker2', 'xy')
	makeLuaSprite('sticker3', 'transitionSwag/stickers-set-1/silvieSticker3', 0, 0)
	addLuaSprite('sticker3', true)
	setProperty('sticker3.alpha', 0.000001)
	screenCenter('sticker3', 'xy')
	setObjectCamera('sticker1', 'camOTHER')
	setObjectCamera('sticker2', 'camOTHER')
	setObjectCamera('sticker3', 'camOTHER')
end

function onEvent(name, value1, value2, value3)
	if name == 'Sticker Appear' then
		if value1 == '1' then
			setProperty('sticker1.alpha', 1)
			setProperty('sticker2.alpha', 0)
			setProperty('sticker3.alpha', 0)
		end
		if value1 == '2' then
			setProperty('sticker2.alpha', 1)
			setProperty('sticker1.alpha', 0)
			setProperty('sticker3.alpha', 0)
		end
		if value1 == '3' then
			setProperty('sticker3.alpha', 1)
			setProperty('sticker1.alpha', 0)
			setProperty('sticker2.alpha', 0)
		end
		if value1 == 'gone' then
			setProperty('sticker1.alpha', 0)
			setProperty('sticker2.alpha', 0)
			setProperty('sticker3.alpha', 0)
		end
	end
end