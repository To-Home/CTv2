extends Skill


func setup_desc():
	description = "FORECAST STOCK PRICES BASED ON YOUR INTUITION. IS SOMEWHAT UNRELIABLE."



func setup_desc_for_load():
	setup_desc()
	
	
	

func check() -> bool:
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.balance += 99999
	pass
