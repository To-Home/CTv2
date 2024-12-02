extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	description1 = "REACH NET WORTH OF: $" + str(main_screen.format_number_big(snapped((main_screen.total_value-main_screen.loaned_amount)*1.5, 100))) + "(+30%)\n[color=green]REWARD ON SUCCESS: +1 SP\n[color=firebrick]PENALTY ON FAILURE: -10 ALL MAX STATS"
	description2 = "REACH NET WORTH OF: $" + str(main_screen.format_number_big(	snapped((main_screen.total_value-main_screen.loaned_amount)*2, 100))) + "(+100%)\n[color=green]REWARD ON SUCCESS: +3 SP\n[color=firebrick]PENALTY ON FAILURE: -20 ALL MAX STATS"
	description3 = "REACH NET WORTH OF: $" + str(main_screen.format_number_big(	snapped((main_screen.total_value-main_screen.loaned_amount)*5, 100))) + "(+400%)\n[color=green]REWARD ON SUCCESS: +15 SP\n[color=firebrick]PENALTY ON FAILURE: -80 ALL MAX STATS"
	
		
	
	texture_rect.texture = thumbnail


func check() -> bool:
	var current_event
	var index = 0
	
	var duplicate = false

	for x in main_screen.active_events.size():
		if main_screen.active_events[index].event_id == self.event_id:
			duplicate = true

		index += 1
		
	
	if duplicate == false:
		return true
	else:
		return false
		
	#return true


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
		main_screen.year_objective_amount += (main_screen.total_value - main_screen.loaned_amount) * 1.3
		main_screen.year_objective_percent = 30
		main_screen.year_objective_reward = 1
		main_screen.year_objective_penalty = 10
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.year_objective_amount += (main_screen.total_value - main_screen.loaned_amount) * 2
		main_screen.year_objective_percent = 100
		main_screen.year_objective_reward = 3
		main_screen.year_objective_penalty = 20
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		main_screen.year_objective_amount += (main_screen.total_value - main_screen.loaned_amount) * 5
		main_screen.year_objective_percent = 400
		main_screen.year_objective_reward = 15
		main_screen.year_objective_penalty = 80
			
		connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	
	already_triggered = true


func triggered_death():
	var index = main_screen.active_events.find(self)
	print(main_screen.active_events.find(self))
	main_screen.active_events.remove_at(index)
	
	death()
	

func death():
	if choice_numb == 1:
		pass
		
	if choice_numb == 2:
		pass

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
