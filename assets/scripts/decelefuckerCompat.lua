--this script is there to try and attempt its best to fix and make the dogshit code written by dece "usable"

function onCreatePost()
	local eventsLength = getProperty('eventNotes.length')
	for i = 0, eventsLength - 1 do
		local eventName = getPropertyFromGroup('eventNotes', i, 'event')
		if eventName == 'Subtitle' then
			makeLuaText('subTxt', '', 0, 1000, 552)
			setTextBorder('subTxt', 2.5)
			setObjectCamera('subTxt', 'camOther')
			addLuaText('subTxt')
		end
	end
end

function onEvent(n, v1, v2)
	if n == 'Set Cam Zoom' then
		setProperty('defaultCamZoom', v1)
	end
	if n == 'Camera rotation' then
		doTweenAngle('camAngleTween', 'camGame', v1, v2, 'quintOut')
	end
	if n == 'Subtitle' then
		--debugPrint(v2)
		setTextSize('subTxt', 50)
		if v1:lower() == 'scribble' then
			setTextFont('subTxt', 'OMORI_ALT.ttf')
		elseif v1:lower() == 'hard' then
			setTextFont('subTxt', 'OMORI_ALT.ttf')
			setTextColor('subTxt', 'FF0000')
			setTextSize('subTxt', 58)
		elseif v1:lower() == 'kel' then
			setTextColor('subTxt', 'FFAB3B')
		elseif v1:lower() == 'aubrey' then
			setTextColor('subTxt', 'FF72FC')
		end
		if v2 == '' then
			if not subtitleTween then
				doTweenAlpha('subtitleTween', 'subTxt', 0, 0.2, 'sineOut')
			else
				setTextString('subTxt', v2)
				doTweenAlpha('subtitleTween', 'subTxt', 1, 0.2, 'sineOut')
			end
			cancelTween('subtitleTween')
			subtitleTween = true
		end
		if v2 == 'Liar.' and stringStartsWith(songName:lower(), 'arisen') then
			setProperty('subTxt.x', getRandomInt(150, 1120))
		else
			screenCenter('subTxt', 'x')
		end
	end
end

function onTweenCompleted(tag, vars)
	if tag == 'subtitleTween' then
		subtitleTween = false
	end
end

local actualSetObjectCamera = setObjectCamera

function setObjectCamera(object, camera)
	if stringStartsWith(version, '1.0') then
		if string.lower(camera) == "game" then camera = "camGame" end
		if string.lower(camera) == "camgame" then camera = "camGame" end

		if string.lower(camera) == "hud" then camera = "camHUD" end
		if string.lower(camera) == "camhud" then camera = "camHUD" end

		if string.lower(camera) == "other" then camera = "camOther" end
		if string.lower(camera) == "camother" then camera = "camOther" end

		if (camera == "camGame") or (camera == "camHUD") or (camera == "camOther") then
			setProperty(object .. '.camera', instanceArg(camera), false, true)
		end
	else
		actualSetObjectCamera(object, camera)
	end
end
