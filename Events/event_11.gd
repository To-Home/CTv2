extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	description1 = "[color=firebrick]-5 HEALTH PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX HEALTH"
	description2 = "[color=firebrick]-5 SANITY PER QUARTER END\n[color=green]PERMANANTLY GAIN +5 MAX SANITY"
	description3 = "YOU CHOSE TO DO NOTHING\nTHIS HAS NO EFFECTS"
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
		main_screen.max_health += 5
		main_screen.health_modifier -= 5
		
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.max_sanity += 5
		main_screen.sanity_modifier -= 5
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		
		
		
		connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	
	already_triggered = true


func death():
	if choice_numb == 1:
		main_screen.health_modifier += 5
		
	if choice_numb == 2:
		main_screen.sanity_modifier += 5

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
