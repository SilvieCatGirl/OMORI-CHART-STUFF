defaultY = 0
function onCreatePost()
	defaultY = getProperty('boyfriend.y')
end



function onUpdate(elapsed)

  if curStep >= 0 then

    songPos = getSongPosition()

    local currentBeat = (songPos/1000)*(bpm/80)

    doTweenY(bfTweenY, 'boyfriend', 110*math.sin((currentBeat*0.4)*math.pi),0.001)

  end

end