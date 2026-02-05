function onEvent(name)
	if name == 'middlescroll' then
	noteTweenX('oppo0', 0, 415, 1.5, 'quartInOut')
	noteTweenX('oppo1', 1, 525, 1.5, 'quartInOut')
	noteTweenX('oppo2', 2, 635, 1.5, 'quartInOut')
	noteTweenX('oppo3', 3, 745, 1.5, 'quartInOut')
	noteTweenAlpha("NoteAlpha2", 1, 0.75, 1, 'quartInOut')
	noteTweenAlpha("NoteAlpha4", 3, 0.75, 1, 'quartInOut')
	noteTweenAlpha("NoteAlpha3", 2, 0.75, 1, 'quartInOut')
	noteTweenAlpha("NoteAlpha1", 0, 0.75, 1, 'quartInOut')
	noteTweenAngle('opporotate0', 0, 360, 1, 'quartInOut')
	noteTweenAngle('opporotate1', 1, 360, 1, 'quartInOut')
	noteTweenAngle('opporotate2', 2, 360, 1, 'quartInOut')
	noteTweenAngle('opporotate3', 3, 360, 1, 'quartInOut')
	noteTweenX('play0', 4, 415, 1, 'quartInOut')
	noteTweenX('play1', 5, 525, 1, 'quartInOut')
	noteTweenX('play2', 6, 635, 1, 'quartInOut')
	noteTweenX('play3', 7, 745, 1, 'quartInOut')
	noteTweenAngle('playrotate0', 4, 360, 1, 'quartInOut')
	noteTweenAngle('playrotate1', 5, 360, 1, 'quartInOut')
	noteTweenAngle('playrotate2', 6, 360, 1, 'quartInOut')
	noteTweenAngle('playrotate3', 7, 360, 1, 'quartInOut')
	end
end


