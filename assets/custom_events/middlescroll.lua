function onEvent(name, v1)
	if name == 'middlescroll' then
		if v1 == '' then
			noteTweenX('oppo0', 0, 415, 1.5, 'quartInOut')
			noteTweenX('oppo1', 1, 525, 1.5, 'quartInOut')
			noteTweenX('oppo2', 2, 635, 1.5, 'quartInOut')
			noteTweenX('oppo3', 3, 745, 1.5, 'quartInOut')
			noteTweenAlpha("NoteAlpha2", 1, 0, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha4", 3, 0, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha3", 2, 0, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha1", 0, 0, 1, 'quartInOut')
			noteTweenX('play0', 4, 415, 1, 'quartInOut')
			noteTweenX('play1', 5, 525, 1, 'quartInOut')
			noteTweenX('play2', 6, 635, 1, 'quartInOut')
			noteTweenX('play3', 7, 745, 1, 'quartInOut')
		end
		if v1 == 'stop' then
			noteTweenX('oppo0', 0, 75, 1.5, 'quartInOut')
			noteTweenX('oppo1', 1, 185, 1.5, 'quartInOut')
			noteTweenX('oppo2', 2, 305, 1.5, 'quartInOut')
			noteTweenX('oppo3', 3, 415, 1.5, 'quartInOut')
			noteTweenAlpha("NoteAlpha2", 1, 1, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha4", 3, 1, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha3", 2, 1, 1, 'quartInOut')
			noteTweenAlpha("NoteAlpha1", 0, 1, 1, 'quartInOut')
			noteTweenX('play0', 4, 745, 1, 'quartInOut')
			noteTweenX('play1', 5, 855, 1, 'quartInOut')
			noteTweenX('play2', 6, 965, 1, 'quartInOut')
			noteTweenX('play3', 7, 1075, 1, 'quartInOut')
		end
	end
end


