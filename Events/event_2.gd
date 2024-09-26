extends Event




func check() -> bool:
	if main_screen.health > -1:
		return true
	else:
		return false



func event_basic_function():
	#CHECK AND DECREASE DURATION.
	print("event basic func triggered for " + str(self))
	duration_turns -= 1
		
	#AND THEN, TRIGGER DEPENDING ON MADE CHOICE
	
	if choice_numb == 1:
		main_screen.health_modifier -= 10
	
		
		if self.finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	if choice_numb == 2:
		
		main_screen.reputation_modifier -= 10
		
		if self.finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
		
	if choice_numb == 3:
			
		event_unique_function()
		
		if self.finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) +" TURN(S) REMAINING)\n\n" + str(description3)
		
	
#THIS FUNCTION GETS TRIGGERED WHEN SPAWNED.
#NEEDS A 'DE-TRIGGER' FUCTION TO BE TRIGGERED ON DEATH.

func event_unique_function():
	if choice_numb == 3 and already_triggered == false:
		main_screen.today_age += 1000
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true
	


func death():
	
	if choice_numb == 3:
		main_screen.today_age -= 1000
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
