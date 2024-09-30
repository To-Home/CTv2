extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	if personal_var == 0:
		personal_var = randi_range(1,4)
		
	
	if personal_var == 1:
		title1 = "UPGRADE MAX HEALTH"
		title2 = "UPGRADE MAX SANITY"
		
		description1 = "[color=firebrick]-5 HEALTH PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX HEALTH"
		description2 = "[color=firebrick]-5 SANITY PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX SANITY"

	elif personal_var == 2:
		title1 = "UPGRADE MAX HEALTH"
		title2 = "UPGRADE MAX EXCITEMENT"
		
		description1 = "[color=firebrick]-5 HEALTH PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX HEALTH"
		description2 = "[color=firebrick]-5 EXCITEMENT PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX EXCITEMENT"

	elif personal_var == 3:
		title1 = "UPGRADE MAX SANITY"
		title2 = "UPGRADE MAX REP."
		
		description1 = "[color=firebrick]-5 SANITY PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX SANITY"
		description2 = "[color=firebrick]-5 REPUTATION PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX REP."

	elif personal_var == 4:
		title1 = "UPGRADE MAX REP."
		title2 = "UPGRADE MAX EXCITEMENT"
		
		description1 = "[color=firebrick]-5 REPUTATION PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX REP."
		description2 = "[color=firebrick]-5 EXCITEMENT PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX EXCITEMENT"
		
	description3 = "YOU CHOOSE TO DO NOTHING\n[color=darkgray](THIS HAS NO EFFECTS)"
		
		
	texture_rect.texture = thumbnail


func check() -> bool:
	
	return true
#
#	var current_event
#	var index = 0
#
#	var duplicate = false
#
#	for x in main_screen.active_events.size():
#		if main_screen.active_events[index].event_id == self.event_id:
#			duplicate = true
#
#		index += 1
#
#
#	if duplicate == false:
#		return true
#	else:
#		return false


func event_basic_function():
	#CHECK AND DECREASE DURATION.
	print("event basic func triggered for " + str(self))
	duration_turns -= 1
	
	
	
	#AND THEN, TRIGGER DEPENDING ON MADE CHOICE
	
	if choice_numb == 1:
		
		event_unique_function1()
		
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
		
		
		
	if choice_numb == 2:

		event_unique_function2()
		
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
		
		
		
	if choice_numb == 3:

		event_unique_function3()
		
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
		
		
		
		
		
		
func event_unique_function1():
	if choice_numb == 1 and already_triggered == false:
		
		#CHOICE 1 FUNCTION
		if personal_var == 1:
			main_screen.max_health += 5
			main_screen.health_modifier -= 5
		elif personal_var ==2:
			main_screen.max_health += 5
			main_screen.health_modifier -= 5
		elif personal_var ==3:
			main_screen.max_sanity += 5
			main_screen.sanity_modifier -= 5
		elif personal_var ==4:
			main_screen.max_reputation += 5
			main_screen.reputation_modifier -= 5
			
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		if personal_var == 1:
			main_screen.max_sanity += 5
			main_screen.sanity_modifier -= 5
		elif personal_var ==2:
			main_screen.max_excitement += 5
			main_screen.excitement_modifier -= 5
		elif personal_var ==3:
			main_screen.max_reputation += 5
			main_screen.reputation_modifier -= 5
		elif personal_var ==4:
			main_screen.max_excitement += 5
			main_screen.excitement_modifier -= 5
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		
		triggered_death()
		
		connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	
	already_triggered = true

func triggered_death():
	var index = main_screen.active_events.find(self)
	print("find" + str(main_screen.active_events.find(self)))
	main_screen.active_events.remove_at(index)
	
	death()
	
func death():
	if choice_numb == 1:
		if personal_var == 1:
			main_screen.health_modifier += 5
		elif personal_var ==2:
			main_screen.health_modifier += 5
		elif personal_var ==3:
			main_screen.sanity_modifier += 5
		elif personal_var ==4:
			main_screen.reputation_modifier += 5
		
	if choice_numb == 2:
		if personal_var == 1:
			main_screen.sanity_modifier += 5
		elif personal_var ==2:
			main_screen.excitement_modifier += 5
		elif personal_var ==3:
			main_screen.reputation_modifier += 5
		elif personal_var ==4:
			main_screen.excitement_modifier += 5

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
