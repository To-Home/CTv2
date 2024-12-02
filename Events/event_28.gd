extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect
@onready var current_stat_label = $ChoicePanel/TextureRect/spinbox/CurrentStatLabel

func _ready():
	
	sac_spin_box.max_value = main_screen.max_excitement-1
	
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX EXCITEMENT\n[color=green]BUFF LUCK BY " + str((personal_var+(personal_var/2))/5) + "\n(SCALES WITH BIGGER SACRIFICES)"
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX EXCITEMENT\n[color=green]INCREASE THIS YEAR'S OBJECTIVE REWARD BY " + str(snapped(personal_var/20, 1)) + " SP"
	
	description3 = "CHOOSE TO DO NOTHING\n(COST WILL BE REFUNDED)"
	texture_rect.texture = thumbnail

	
	if main_screen.sanity_modifier < 0:
		current_stat_label.text = "[right]CURRENT EXCITEMENT: " + str(main_screen.excitement) + "/" + str(main_screen.max_excitement) + " [color=firebrick](" + str(main_screen.excitement_modifier) + ")"
	else:
		current_stat_label.text = "[right]CURRENT EXCITEMENT: " + str(main_screen.excitement) + "/" + str(main_screen.max_excitement) + " [color=green](" + str(main_screen.excitement_modifier) + ")"


@onready var sac_spin_box = $ChoicePanel/TextureRect/spinbox/SacSpinBox


func _input(event):
	if sac_spin_box != null:
		if event.is_action_pressed("left_click"):
			sac_spin_box.get_line_edit().release_focus()

func _on_sac_max_button_pressed():
	sac_spin_box.value = sac_spin_box.max_value
	

	
func _on_sac_spin_box_value_changed(value):
	personal_var = value
	update_personal_var()
	
	print(personal_var)
	
	

func update_personal_var():
	personal_var = sac_spin_box.value
	
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX EXCITEMENT\n[color=green]BUFF LUCK BY " + str((personal_var+(personal_var/2))/5) + "\n(SCALES WITH BIGGER SACRIFICES)"
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX EXCITEMENT\n[color=green]INCREASE THIS YEAR'S OBJECTIVE REWARD BY " + str(snapped(personal_var/20, 1)) + " SP"
	
	
	
func check() -> bool:
	
	return true


func event_basic_function():
	#CHECK AND DECREASE DURATION.
	print("event basic func triggered for " + str(self))
	duration_turns -= 1
	
	
	
	#AND THEN, TRIGGER DEPENDING ON MADE CHOICE
	
	if choice_numb == 1:
		
		event_unique_function1()
		

		
		
	if choice_numb == 2:

		event_unique_function2()
		

		
	if choice_numb == 3:

		event_unique_function3()
		

		
		
		
		
		
func event_unique_function1():
	if choice_numb == 1 and already_triggered == false:
		
		#CHOICE 1 FUNCTION
		
		main_screen.max_excitement -= personal_var
		
	
		main_screen.luck += snapped((personal_var+(personal_var/2))/5, 1)
		
		
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.max_excitement -= personal_var
		
		main_screen.year_objective_reward += snapped((personal_var/20), 1)
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		triggered_death()
		
		main_screen.balance += 1000 * (1+(main_screen.inflation/100))
		connected_thumbnail.tooltip_label.text = str(title3) + "\n\n[color=gray][font_size=20]" + str(description3)
	
	already_triggered = true


func triggered_death():
	var index = main_screen.active_events.find(self)
	print(main_screen.active_events.find(self))
	main_screen.active_events.remove_at(index)
	
	death()

func death():
	if choice_numb == 1:
		main_screen.luck -= snapped((personal_var+(personal_var/2))/5, 1)
		
	if choice_numb == 2:
		main_screen.bonus_reward_mult -= snapped((personal_var/50), 0.01)

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
