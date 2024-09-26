extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	description1 = "[color=green]+1 SKILL REROLL COUNT"
	description2 = "[color=green]+10 LUCK"
	
	if personal_var == 0:
		description3 = "[color=firebrick]SPEND $10 \n[color=green]WIN $10,000 BY 50% CHANCE"
	elif personal_var == 1:
		description3 = "[color=green]YOU WON $10,000!"
	elif personal_var == 2:
		description3 = "[color=firebrick]YOU LOST $10..."
		
	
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
		main_screen.max_skill_reroll_count += 1
		main_screen.skill_reroll_count = main_screen.max_skill_reroll_count
		
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.luck += 10
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		personal_var = randi_range(1,2)
		
		if personal_var == 1:
			main_screen.balance += 10000
			main_screen.newday_animation.play("ScreenShake_Green")
			description3 = "[color=green]YOU WON $10,000!"
		else:
			main_screen.newday_animation.play("ScreenShake")
			description3 = "[color=firebrick]YOU LOST $10..."
			
		connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	
	already_triggered = true


func death():
	if choice_numb == 1:
		main_screen.max_skill_reroll_count -= 1
		if main_screen.skill_reroll_count != 0:
			main_screen.skill_reroll_count = main_screen.max_skill_reroll_count
		
	if choice_numb == 2:
		main_screen.luck -= 10

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
