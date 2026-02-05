function onCreate()
    precacheSound('taunt')
end
function onCreatePost()
    makeLuaSprite('taunteffect', 'Super_Smash_Bros_Melee_box_art', 0, 0)
    addLuaSprite('taunteffect',true)
    scaleObject('taunteffect', 10, 2)
    setObjectCamera('taunteffect', 'hud')
    setObjectOrder('taunteffect', 0, 'uiGroup')
    screenCenter('taunteffect')
    setProperty('taunteffect.visible',false)
end

function onEvent(name, value1, value2)
    if name == 'pizzatowertauntsfx' then
        if value1 == '1' then
        playSound('taunt')
        setProperty('taunteffect.visible',true)
    elseif value1 == '2'  or '0' then
        setProperty('taunteffect.visible',false)
    end
end
end