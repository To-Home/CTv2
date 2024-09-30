extends Skill




func setup_desc():
	description = "FORECAST STOCK PRICES BASED ON YOUR INTUITION. IS SOMEWHAT UNRELIABLE."


func check() -> bool:

		return true
		
func skill_effect():
	main_screen.sixth_sense_enabled = true
	main_screen.sixth_sense_value = 5
	pass
