function onStepHit()
	if curStep == 1848 then --black space set up
	
		makeLuaSprite('EVILDOOR', 'stages/whitespace/EVILDOOR', 500, 210);
		setScrollFactor('EVILDOOR', 0.85, 0.85);
		scaleObject('EVILDOOR', 1.25, 1.25);
		addLuaSprite('EVILDOOR', false);
		doTweenAlpha("EVILDOOR", "EVILDOOR", 0, 0.0001, "linear")
	
		makeLuaSprite('EVILFLOOR', 'stages/whitespace/EVILFLOOR', -650, 600);
		setScrollFactor('EVILFLOOR', 1, 1);
		scaleObject('EVILFLOOR', 1.1, 1.1);
		addLuaSprite('EVILFLOOR', false);
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 0, 0.0001, "linear")
		
		makeLuaSprite('EVILSKETCHBOOK', 'stages/whitespace/EVILSKETCHBOOK', 1165, 700);
		setScrollFactor('EVILSKETCHBOOK', 1, 1);
		scaleObject('EVILSKETCHBOOK', 0.5, 0.5);
		addLuaSprite('EVILSKETCHBOOK', false);
		doTweenAlpha("EVILSKETCHBOOK", "EVILSKETCHBOOK", 0, 0.0001, "linear")
		
		makeLuaSprite('EVILBULB', 'stages/whitespace/EVILBULB', 1000, -220);
		setScrollFactor('EVILBULB', 0.9, 0.9);
		scaleObject('EVILBULB', 0.35, 0.35);
		addLuaSprite('EVILBULB', false);
		doTweenAlpha("EVILBULB", "EVILBULB", 0, 0.0001, "linear")
		
		makeLuaSprite('doors', 'stages/whitespace/doors', -100, 0);
		setScrollFactor('doors', 0.85, 0.85);
		scaleObject('doors', 1.25, 1.25);
		addLuaSprite('doors', false);
		doTweenAlpha("doors", "doors", 0, 0.0001, "linear")
		
		
		--doTweenAlpha("EVILFLOOR", "EVILFLOOR", 1, 10, "linear")
	end
	
	if curStep == 1856 then --black space
	
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 1, 16, "linear")
		doTweenAlpha("EVILDOOR", "EVILDOOR", 1, 16, "linear")
		doTweenAlpha("EVILSKETCHBOOK", "EVILSKETCHBOOK", 1, 16, "linear")
		doTweenAlpha("EVILBULB", "EVILBULB", 1, 16, "linear")
		doTweenAlpha("door", "door", 0, 26, "linear")
		doTweenAlpha("floor", "floor", 0, 26, "linear")
		doTweenAlpha("sketchbook", "sketchbook", 0, 16, "linear")
		doTweenAlpha("lightbulb", "lightbulb", 0, 16, "linear")
		doTweenAlpha("doors", "doors", 1, 17, "linear")
		doTweenAlpha("bgWhite", "bgWhite", 0, 17, "linear")
		
		--doTweenAlpha("bgWhite", "bgWhite", 0, 16, "linear")
	end

	if curStep == 2996 then --white space return
	
		doTweenAlpha("EVILFLOOR", "EVILFLOOR", 0, 25, "linear")
		doTweenAlpha("EVILDOOR", "EVILDOOR", 0, 25, "linear")
		doTweenAlpha("EVILSKETCHBOOK", "EVILSKETCHBOOK", 0, 25, "linear")
		doTweenAlpha("EVILBULB", "EVILBULB", 0, 25, "linear")
		doTweenAlpha("door", "door", 1, 25, "linear")
		doTweenAlpha("floor", "floor", 1, 25, "linear")
		doTweenAlpha("sketchbook", "sketchbook", 1, 25, "linear")
		doTweenAlpha("lightbulb", "lightbulb", 1, 25, "linear")
		doTweenAlpha("doors", "doors", 0, 26, "linear")
		doTweenAlpha("bgWhite", "bgWhite", 1, 26, "linear")
	end
end