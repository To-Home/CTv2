extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect
@onready var current_stat_label = $ChoicePanel/TextureRect/spinbox/CurrentStatLabel

func _ready():
	
	sac_spin_box.max_value = main_screen.max_sanity-1
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX SANITY\n[color=green]SKIP FORWARD " + str(personal_var*2*main_screen.time_slip_mult) + " DAYS\nTHIS WILL NOT INCREASE INFLATION NOR STAT DECAY."
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX SANITY\n[color=green]INCREASE QUARTERLY INCOME BY +" + str(main_screen.format_number_big_with_k(snapped((main_screen.total_value/100) * personal_var/10,100))) + "\n(SCALES WITH YOUR TOTAL VALUE)"
	
	description3 = "CHOOSE TO DO NOTHING\n(COST WILL BE REFUNDED)"
	texture_rect.texture = thumbnail

	
	if main_screen.sanity_modifier < 0:
		current_stat_label.text = "[right]CURRENT SANITY: " + str(main_screen.sanity) + "/" + str(main_screen.max_sanity) + " [color=firebrick](" + str(main_screen.sanity_modifier) + ")"
	else:
		current_stat_label.text = "[right]CURRENT SANITY: " + str(main_screen.sanity) + "/" + str(main_screen.max_sanity) + " [color=green](" + str(main_screen.sanity_modifier) + ")"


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
	
	description1 = "[color=firebrick]LOSE " + str(personal_var) + " MAX SANITY\n[color=green]SKIP FORWARD " + str(personal_var*2*main_screen.time_slip_mult) + " DAYS\nTHIS WILL NOT INCREASE INFLATION NOR STAT DECAY."
	description2 = "[color=firebrick]LOSE " + str(personal_var) + " MAX SANITY\n[color=green]INCREASE QUARTERLY INCOME BY +" + str(main_screen.format_number_big_with_k(snapped((main_screen.total_value/100) * personal_var/10,100)))
	
	
	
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
		
		main_screen.max_sanity -= personal_var
		
		if floor(personal_var/5) >= 1:
		
			main_screen.ap.play("SceneSwap_2")
			main_screen.temp_text.text = "[center]YOU SENSE TIME\nFLOWING THROUGH YOU..."
			var temptext_tween = main_screen.temp_text.create_tween()
			temptext_tween.tween_property(main_screen.temp_text, "visible_ratio", 1.0, 0.8).from(0.0)
			
			for x in personal_var * 2 * main_screen.time_slip_mult:
				main_screen.new_day(false)
				
			#main_screen.today_age += floor(personal_var/20)
			#main_screen.today_month += (floor(personal_var/5) - floor(personal_var/20))*3
		
		
			#AudioServer.playback_speed_scale *= 1.2
			
			#await get_tree().create_timer(4).timeout
			
			#AudioServer.playback_speed_scale /= 1.2
			
			
			connected_thumbnail.tooltip_label.text = str(title1) + "\n\n[color=gray][font_size=20]" + str(description1)
		
		else:
			triggered_death()
		
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.max_sanity -= personal_var
		main_screen.income += snapped((main_screen.total_value/100) * personal_var/10,100)
		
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
		pass
		
	if choice_numb == 2:
		main_screen.income -= snapped((main_screen.total_value/100) * personal_var/10,100)

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
