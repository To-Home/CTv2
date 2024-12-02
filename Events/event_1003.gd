extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	

	description1 = "DOUBLE THIS YEAR'S TARGET NET WORTH, OBJECTIVE REWARD, AND OBJECT PENALTY"
	description2 = "HALF THIS YEAR'S TARGET NET WORTH AND OBJECTIVE REWARD."
	
	description3 = "DECIDE AGAINST DOING ANYTHING AT THIS TIME.\n(COST WILL BE REFUNDED)"
	
	texture_rect.texture = thumbnail
	
	
	main_screen.connect("obj_finished" , triggered_death)


func check() -> bool:
	if main_screen.on_bonus == false:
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
			connected_thumbnail.tooltip_label.text = str(title2) + "\n\n[color=gray][font_size=20]" + str(description2)
		
		
		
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

		main_screen.year_objective_amount *= 2
		main_screen.year_objective_percent *= 2
		main_screen.year_objective_reward *= 2
		main_screen.year_objective_penalty *= 2
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n\n[color=gray][font_size=20]" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.year_objective_amount /= 2
		main_screen.year_objective_percent /= 2
		main_screen.year_objective_reward /= 2
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n\n[color=gray][font_size=20]" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		main_screen.balance += 1000 * ((main_screen.inflation + 100) /100)
		triggered_death()
		connected_thumbnail.tooltip_label.text = str(title3) + "\n\n[color=gray][font_size=20]" + str(description3)
	
	already_triggered = true


func triggered_death():
	var index = main_screen.active_events.find(self)
	print(main_screen.active_events.find(self))
	main_screen.active_events.remove_at(index)
	
	death()

func death():
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
