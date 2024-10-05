extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

@onready var current_stat_label = $ChoicePanel/TextureRect/spinbox/CurrentStatLabel

var rate = snapped(randf_range(2,10),0.01)
var chance_mult = snapped(randf_range(0.1,1.2), 0.01)
	
func _ready():
	
	sac_spin_box.max_value = main_screen.balance
	
	description1 = "[color=firebrick]BET $" + str(main_screen.format_number_big(personal_var)) + "\n[color=green]" + str(main_screen.luck + 100*snapped((1/rate)*chance_mult, 0.01)) + "% CHANCE TO WIN x" + str(rate) + " BET AMOUNT\n(CHANCES INCREASE WITH LUCK)"
	description2 = "[color=firebrick]BET $" + str(main_screen.format_number_big(personal_var)) + "\n[color=green]" + str(snapped((main_screen.luck/2),1) + 100*snapped(((1/rate)*chance_mult)/2, 0.01)) + "% CHANCE TO WIN x" + str(rate*2) + " BET AMOUNT\n(CHANCES INCREASE WITH LUCK)"
	
	description3 = "YOU CHOOSE TO DO PASS THIS TIME"
	
	texture_rect.texture = thumbnail
	

	current_stat_label.text = "[right]CURRENT BALANCE: $" + str(main_screen.format_number_big(main_screen.balance)) 


@onready var sac_spin_box = $ChoicePanel/TextureRect/spinbox/SacSpinBox




func _on_sac_max_button_pressed():
	sac_spin_box.value = sac_spin_box.max_value
	

	
func _on_sac_spin_box_value_changed(value):
	personal_var = value
	update_personal_var()
	
	print(personal_var)
	
	

func update_personal_var():
	personal_var = sac_spin_box.value
	
	description1 = "[color=firebrick]BET $" + str(main_screen.format_number_big(personal_var)) + "\n[color=green]" + str(main_screen.luck + 100*snapped((1/rate)*chance_mult, 0.01)) + "% CHANCE TO WIN x" + str(rate) + " BET AMOUNT\n(CHANCES INCREASE WITH LUCK)"
	description2 = "[color=firebrick]BET $" + str(main_screen.format_number_big(personal_var)) + "\n[color=green]" + str(main_screen.luck + 100*snapped(((1/rate)*chance_mult)/2, 0.01)) + "% CHANCE TO WIN x" + str(rate*2) + " BET AMOUNT\n(CHANCES INCREASE WITH LUCK)"
	
	
	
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

		if randf_range(0,1) <= (main_screen.luck/100) + snapped((1/rate)*chance_mult, 0.01):
			
			main_screen.sell_positive.play()
			main_screen.newday_animation.play("ScreenShake_Green")
			
			main_screen.balance -= personal_var
			
			main_screen.balance += personal_var * rate
			
			if main_screen.consilience == true:
				main_screen.experience += personal_var * rate
				description1 = "[color=green]YOU WON!\nYOU GAINED $" + str(main_screen.format_number_big(snapped((personal_var * rate) - personal_var, 1)) + "\nYOU ALSO GAINED EQUAL AMOUNT OF EXP")
			else:
				description1 = "[color=green]YOU WON!\nYOU GAINED $" + str(main_screen.format_number_big(snapped((personal_var * rate) - personal_var, 1)))
	
		else:
			main_screen.sell_negative.play()
			main_screen.newday_animation.play("ScreenShake")
			
			main_screen.balance -= personal_var
			
			description1 = "[color=firebrick]YOU LOST...\nYOU THREW AWAY -$" + str(main_screen.format_number_big(personal_var))
		
		
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n\n[color=gray][font_size=20]" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		if randf_range(0,1) <= (main_screen.luck/200) +snapped(((1/rate)*chance_mult)/2, 0.01):
			
			main_screen.sell_positive.play()
			main_screen.newday_animation.play("ScreenShake_Green")
			
			main_screen.balance -= personal_var
			
			main_screen.balance += personal_var * rate * 2
			
			if main_screen.consilience == true:
				main_screen.experience += personal_var * rate
				description2 = "[color=green]YOU WON!\nYOU GAINED $" + str(main_screen.format_number_big(snapped((personal_var * rate * 2) - personal_var, 1))) + str("YOU ALSO GAINED EQUAL AMOUNT OF EXP.")
			else:
				description2 = "[color=green]YOU WON!\nYOU GAINED $" + str(main_screen.format_number_big(snapped((personal_var * rate * 2) - personal_var, 1)))
	
		else:
			main_screen.sell_negative.play()
			main_screen.newday_animation.play("ScreenShake")
			
			main_screen.balance -= personal_var
			
			
			description2 = "[color=firebrick]YOU LOST...\nYOU THREW AWAY -$" + str(main_screen.format_number_big(personal_var))
			
			
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		
		triggered_death()
		connected_thumbnail.tooltip_label.text = str(title3) + "\n\n[color=gray][font_size=20]" + str(description3)
	
	already_triggered = true




func triggered_death():
	var index = main_screen.active_events.find(self)
	print("find" + str(main_screen.active_events.find(self)))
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







