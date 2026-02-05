defaultY = 0
function onCreatePost()
	defaultY = getProperty('dad.y')
end

function onUpdate(elapsed)

  if curStep >= 1280 then

    songPos = getSongPosition()

    local currentBeat = (songPos/1000)*(bpm/80)

    doTweenY(dadTweenY, 'dad', 110*math.sin((currentBeat*0.1)*math.pi),0.001)

  end

end