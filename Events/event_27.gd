extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect
@onready var current_stat_label = $ChoicePanel/TextureRect/spinbox/CurrentStatLabel

func _ready():
	
	sac_spin_box.max_value = main_screen.max_reputation-1
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX REPUTATION\n[color=green]ALL ITEM PRICES -" + str(snapped(personal_var*1, 0.01)) + "%"
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX REPUTATION\n[color=green]INCREASE LOAN LIMIT BY +$" + str(main_screen.format_number_big_with_k(snapped(personal_var*(personal_var/10)*100,100))) + "\n(SCALES WITH BIGGER SACRIFICES)"
	
	description3 = "CHOOSE TO DO NOTHING\n(COST WILL BE REFUNDED)"
	texture_rect.texture = thumbnail

	
	if main_screen.reputation_modifier < 0:
		current_stat_label.text = "[right]CURRENT REPUTATION: " + str(main_screen.reputation) + "/" + str(main_screen.max_reputation) + " [color=firebrick](" + str(main_screen.reputation_modifier) + ")"
	else:
		current_stat_label.text = "[right]CURRENT REPUTATION: " + str(main_screen.reputation) + "/" + str(main_screen.max_reputation) + " [color=green](" + str(main_screen.reputation_modifier) + ")"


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
	
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX REPUTATION\n[color=green]ALL ITEM PRICES -" + str(snapped(personal_var*1, 0.01)) + "%"
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX REPUTATION\n[color=green]INCREASE LOAN LIMIT BY +$" + str(main_screen.format_number_big_with_k(snapped(personal_var*(personal_var/10)*100,100))) + "\n(SCALES WITH BIGGER SACRIFICES)"
	
	
	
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
		
		main_screen.max_reputation -= personal_var
		

		main_screen.discount_rate -= personal_var/100
		
		main_screen.kill_shop()
		main_screen.load_shop(1,2,3,4)
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
		
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.loan_limit += snapped(personal_var*(personal_var/10)*100,100)
		main_screen.max_reputation -= personal_var
		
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
		main_screen.discount_rate += personal_var/100
		
	if choice_numb == 2:
		main_screen.loan_limit -= snapped(personal_var*(personal_var/10)*10,100)

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
