extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	description1 = "[color=firebrick]-1 EXICTEMENT EVERYDAY \n [color=green]+EXCITEMENT FOR STOCKS BOUGHT"
	description2 = "[color=firebrick]-5 SANITY PER EVERY TRADE \n [color=green]+10 SANITY PER QUARTER END"
	description3 = "[color=firebrick]-10 REPUTATION  PER QUARTER END \n [color=green]HALF THE EXPENSE PER QUARTER END"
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
		main_screen.daily_excitement_modifier += 1
		
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.sanity_modifier += 10
		main_screen.buy_stock_sanity_modifier += 5
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		main_screen.reputation_modifier -= 10
		personal_var = main_screen.expense /2
		main_screen.expense /= 2
		
		
		connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	
	already_triggered = true


func death():
	if choice_numb == 1:
		main_screen.daily_excitement_modifier -= 1
		
	if choice_numb == 2:
		main_screen.sanity_modifier -= 10
		main_screen.buy_stock_sanity_modifier -= 5

	
	if choice_numb == 3:
		main_screen.reputation_modifier += 10
		main_screen.expense += personal_var
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
