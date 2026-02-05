lyricNumber = 0

function onEvent(name, value1, value2, value3)
    if name == 'lyrics' then
        lyricNumber = lyricNumber + 1
        lyricNumber2 = lyricNumber -1
        lyricNumber3 = lyricNumber -2
        lyricNumber4 = lyricNumber -3
        makeLuaText(lyricNumber, '', screenWidth, 0, 500)
        addLuaText(lyricNumber)
	setObjectCamera('lyricNumber', 'camOTHER')
        setTextSize(lyricNumber, value2)
        setTextString(lyricNumber, value1)
        setTextColor(lyricNumber, 'FFFFFF')
	setTextFont(lyricNumber, value3)
        setProperty(lyricNumber2 .. '.alpha', 0)
        setProperty(lyricNumber3 .. '.alpha', 0)
        setProperty(lyricNumber4 .. '.visible', false)
    end
end