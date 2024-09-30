extends Event

@onready var texture_rect = $ChoicePanel/TextureRect/TextureRect

func _ready():
	
	if personal_var == 1:
		choice_numb = 3
		personal_var = snapped((main_screen.total_value/10 + main_screen.loan_limit)*main_screen.loan_limit_mult,1)
	
	description1 = "[color=green]ADD $" + str(main_screen.format_number_big(snapped(personal_var/3, 1))) + " TO YOUR BALANCE\n\n[color=firebrick]-5 SANITY UNTIL LOAN IS REPAID.\n +" + str(snapped(((main_screen.loan_interest*100))/1.5 , 0.1)) + "% ($" + str(main_screen.format_number_big_with_k(snapped((main_screen.loan_interest/1.5) * personal_var/3 ,1))) + ") INTEREST "   + "/ QUARTER"
	description2 = "[color=green]ADD $" + str(main_screen.format_number_big(snapped(personal_var,1))) + " TO YOUR BALANCE\n\n[color=firebrick]-10 SANITY UNTIL LOAN IS REPAID.\n +" + str(snapped(((main_screen.loan_interest*100)) , 0.1)) + "% ($" + str(main_screen.format_number_big_with_k(snapped((main_screen.loan_interest) * personal_var,1))) + ") INTEREST "   + "/ QUARTER"
	
	description3 = "RETHINK ABOUT GETTING A LOAN"
	
	texture_rect.texture = thumbnail
	
	
	main_screen.connect("loan_repaid" , triggered_death)


func check() -> bool:
	if main_screen.on_loan == false:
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
		main_screen.loaned_amount += snapped(((main_screen.total_value/10 + main_screen.loan_limit)*main_screen.loan_limit_mult)/3, 1)
		main_screen.balance +=snapped(((main_screen.total_value/10 + main_screen.loan_limit)*main_screen.loan_limit_mult)/3, 1)
		main_screen.on_loan = true
		main_screen.sanity_modifier -= 5
		main_screen.applied_loan_interest = snapped((main_screen.loan_interest/1.5) * personal_var/3 ,1)
		
		
		connected_thumbnail.tooltip_label.text = str(title1) + "\n\n[color=gray][font_size=20]" + str(description1)
	
	already_triggered = true



func event_unique_function2():
	if choice_numb == 2 and already_triggered == false:
		
		#CHOICE 2 FUNCTION
		main_screen.loaned_amount += snapped(((main_screen.total_value/10 + main_screen.loan_limit)*main_screen.loan_limit_mult), 1)
		main_screen.balance += snapped(((main_screen.total_value/10 + main_screen.loan_limit)*main_screen.loan_limit_mult), 1)
		main_screen.on_loan = true
		main_screen.sanity_modifier -= 10
		main_screen.applied_loan_interest = snapped((main_screen.loan_interest) * personal_var ,1)
		
		
		connected_thumbnail.tooltip_label.text = str(title2) + "\n\n[color=gray][font_size=20]" + str(description2)
	
	already_triggered = true



func event_unique_function3():
	if choice_numb == 3 and already_triggered == false:
		
		#CHOICE 3 FUNCTION
		triggered_death()
		connected_thumbnail.tooltip_label.text = str(title3) + "\n\n[color=gray][font_size=20]" + str(description3)
	
	already_triggered = true


func triggered_death():
	var index = main_screen.active_events.find(self)
	print(main_screen.active_events.find(self))
	main_screen.active_events.remove_at(index)
	
	death()

func death():
	if choice_numb == 1:
		main_screen.sanity_modifier += 5
		
		
	if choice_numb == 2:
		main_screen.sanity_modifier += 10

	
	if choice_numb == 3:
		pass
	
	
	connected_thumbnail.queue_free()
	self.queue_free()
