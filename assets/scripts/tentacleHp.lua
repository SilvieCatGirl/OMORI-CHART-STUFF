--Makes health gain and loss more volatile
local hpChange = 0
local hpHit = 0 --amount added on top every note hit
local hpMiss = 0 --amount added on top every note miss
local hpHitTemp = 0 
local hpMissTemp = 0 

function onCreatePost()
    precacheImage('misc/tentacleHP')

    makeAnimatedLuaSprite('tentacleHp', 'misc/tentacleHP', 0, 0)
    addAnimationByPrefix('tentacleHp', 'smear', 'smear', 24, false)
    addAnimationByPrefix('tentacleHp', 'drip', 'drip', 24, true)

    setObjectOrder('tentacleHp', getObjectOrder('healthBar') + 1) --tentacle is above hp
    addLuaSprite('tentacleHp', true)
    setObjectCamera('tentacleHp', 'hud')
    setProperty('tentacleHp.visible', false)

    --move tentacle to health bar position
    if downscroll then
        setProperty('tentacleHp.flipY', true)
        setProperty('tentacleHp.x', getProperty('healthBarBG.x') - 4)
        setProperty('tentacleHp.y', getProperty('healthBarBG.y'))
    else
        setProperty('tentacleHp.x', getProperty('healthBarBG.x') - 4)
        setProperty('tentacleHp.y', getProperty('healthBarBG.y') + getProperty('healthBarBG.height') - 3)
    end
end

function onUpdate(elapsed)
    if hpChange ~= 0 then
        --the health tween thing
        setProperty('health', getProperty('health') + (hpChange * 0.1))
        hpChange = hpChange * 0.9
    end
end

function tentacleSmear(value1, value2)
    --Lua idiom for setting default
    hpHitTemp = value1 or 0.1
    hpMissTemp = value2 or -0.2

	setProperty('tentacleHp.visible', true)
	--remember offset changes center, which means opposite; +y moves up, +x moves left
	--literally trial and error-ed this give me some love D: -Stahl
    setProperty('tentacleHp.offset.x', 124)
    setProperty('tentacleHp.offset.y', 132)
    objectPlayAnimation('tentacleHp', 'smear', true)
    --30 frame / 24 Fps = 1.25 seconds
    runTimer('smearFinished', 1.25, 1)
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if isSustainNote == false then
        hpChange = hpChange + hpHit
    end
end

function noteMiss(id, direction, noteType, isSustainNote)
    if isSustainNote == false then
        hpChange = hpChange + hpMiss
    end
end

--EVENT STUFF
function onEvent(name, value1, value2)
	if name == 'omoTentacle' then 
        --gain and loss
		tentacleSmear(tonumber(value1), tonumber(value2))
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'smearFinished' then
        setProperty('tentacleHp.flipY', false)
        setProperty('tentacleHp.offset.x', 0)
        setProperty('tentacleHp.offset.y', 0)
        objectPlayAnimation('tentacleHp', 'drip', true)
        hpHit = hpHitTemp
        hpMiss = hpMissTemp
    end
end