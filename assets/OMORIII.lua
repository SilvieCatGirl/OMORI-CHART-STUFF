function onCreate()
	makeLuaSprite('border', 'borders/border_blackspace', 0, 0)
	addLuaSprite('border', true)
	setObjectCamera('border', 'camOTHER')
end

function onCreatePost()
    runHaxeCode([[
        for (i in 0...4) game.strumLineNotes.members[i].x += 50;
        for (i in 4...8) game.strumLineNotes.members[i].x -= 50;
    ]])
	setProperty('camHUD.zoom', 0.75)
end

function onUpdate()
	setProperty('camZooming', false)
end