local minHp = 0
local minHpTemp = 0
local bleeding = 0 --in hp per second
local bleedingTemp = 0

function onCreatePost()
    makeLuaSprite('minHpBar', '', 10, getProperty('healthBar.y'))
    makeGraphic('minHpBar', 10, 10, '404040')
    setObjectCamera('minHpBar', 'hud')
    setObjectOrder('minHpBar', getObjectOrder('healthBar') + 1) --bar is above hp
    addLuaSprite('minHpBar')
    minHp = 0
    setMinHp(minHp)

    --scalpel
    precacheImage('misc/scalpel')

    makeAnimatedLuaSprite('scalpel', 'misc/scalpel', -1000, -1000)
    addAnimationByPrefix('scalpel', 'bleed', 'bleed', 24, true)
    addAnimationByPrefix('scalpel', 'jab', 'jab', 24, false)
    addAnimationByPrefix('scalpel', 'raise', 'raise', 24, false)
    addAnimationByPrefix('scalpel', 'slice', 'slice', 24, false)
end

function onUpdate(elapsed)
    local curHealth = getProperty('health')
	if curHealth < minHp then
        setProperty('health', 0)
        close(true)
    end
end

function onStepHit()
    --bleeding in step to avoid updating too much stuff
    --relative to bpm since its in steps + makes drain constant regardless of song speed.
    --Simplifying the math, basically it's proportional of k = 1/15
    --example: 0.4 at 140 bpm = 0.026 hp/sec, Butler uses 0.025
    if bleeding > 0 then
        setProperty('health', getProperty('health') - (bleeding * 15 / curBpm))
        --health -= 0.4 / Conductor.bpm;
    end
end

function setMinHp(value)
    minHp = value
    --target perecent, Total width * percentage of target value
    widthStuff = hpBarWidth(minHp)
    --set width relative to total health bar percent
    setGraphicSize('minHpBar', widthStuff + 1, getProperty('healthBar.height') + 1)
    --update movement, start from right of bar, minus width
    setProperty('minHpBar.x', getProperty('healthBar.x') + getProperty('healthBar.width') - widthStuff)
end

function scalpelCut(hpCut, toBleed)
    --Value 1: Cut value
    --Value 2: Bleed value (-hp/s)
    if toBleed < 0 then
        bleedingTemp = 0
    else
        bleedingTemp = toBleed
    end
    minHpTemp = hpCut

    addLuaSprite('scalpel', true)
    setObjectCamera('scalpel', 'hud')

    local xOffset = -120
    if toBleed > 0 then
        xOffset = -100
    end

    setProperty('scalpel.y', getProperty('healthBar.y') - 47)
    setProperty('scalpel.x', getProperty('healthBar.x') + hpBarWidth(getProperty('healthBar.max') - hpCut) + xOffset) --invert the position, start from right side

    --Too lazy to make an offset system since it's only used once
    setScalpelOffset(32, 123);
    objectPlayAnimation('scalpel', 'raise', true)
    runTimer('raiseScalpel', 0.7, 1)
end

function hpBarWidth(value)
    -- takes total widthm abd tgeb find the position of the health bar
    return getProperty('healthBar.width') * (value / getProperty('healthBar.range'))
end

function setScalpelOffset(x, y)
    setProperty('scalpel.offset.x', x)
    setProperty('scalpel.offset.y', y)
end

--EVENT STUFF
function onEvent(name, value1, value2)
	if name == 'omoMinHp' then 
		setMinHp(tonumber(value1))
	end

    if name == 'omoScalpel' then 
        --Value 1: Cut value
        --Value 2: Bleed value 
		scalpelCut(tonumber(value1), tonumber(value2))
	end
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'raiseScalpel' then
        setProperty('scalpel.visible', true)
        if bleedingTemp > 0 then
            setScalpelOffset(5, 123);
            objectPlayAnimation('scalpel', 'jab', true)
            playSound('effects/stab', 1)
            runTimer('scalpelBleed', 0.25, 1)
        else
            setScalpelOffset(5, 123);
            objectPlayAnimation('scalpel', 'slice', true)
            playSound('effects/cut', 1)
            runTimer('scalpelKill', 0.4, 1)
        end
        runTimer('scalpelCutHp', 0.2, 1)
	end

    if tag == 'scalpelBleed' then
        --loop bleeding anim
        setScalpelOffset(0, 0);
        objectPlayAnimation('scalpel', 'bleed', true)
    end

    if tag == 'scalpelKill' then
        --removeLuaSprite('scalpel')
    end

    if tag == 'scalpelCutHp' then
        setMinHp(minHpTemp)
        bleeding = bleedingTemp
        if bleeding > 0 then
            setProperty('minHpBar.color', 0xff0000)
        else
            setProperty('minHpBar.color', 0xffffff)
        end
    end
end