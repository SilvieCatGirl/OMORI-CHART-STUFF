-- Script by SomeGuyWhoLikesFNF
function onCreatePost()
	makeLuaSprite('debugWindow')
	setObjectCamera('debugWindow', 'camOther')
	addLuaSprite('debugWindow', true);

	makeLuaText('debugTxt', '[Text]', 0, 40, 40)
	setObjectCamera('debugTxt', 'camOther')
	setTextAlignment('debugTxt', 'left')
	addLuaText('debugTxt')

	makeGraphic('debugWindow', getProperty('debugTxt.width'), getProperty('debugTxt.height'), '444444')
	setProperty('debugWindow.alpha', 0.4)
end

function onUpdatePost(elapsed)
	setTextString('debugTxt', 'Score: '..score..'\n\nMisses: '..misses..' ('..ratingFC..')\n\nAccuracy: ' .. math.floor(rating*10000)/100 ..
	'% ('..ratingName..')\n\nSong position: ' .. math.floor(getSongPosition()) ..
	'\n\nCamera Follow Position: [' .. getProperty('camFollow.x') .. ', ' .. getProperty('camFollow.y') .. ']')

	makeGraphic('debugWindow', getProperty('debugTxt.width'), getProperty('debugTxt.height'), '444444')
	setProperty('debugWindow.x', getProperty('debugTxt.x'))
	setProperty('debugWindow.y', getProperty('debugTxt.y'))
	setProperty('debugWindow.alpha', 0.4)

	setProperty('debugTxt.y', screenHeight - (getProperty('debugTxt.height') + 40))
end