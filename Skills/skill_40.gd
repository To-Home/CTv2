extends Skill




func setup_desc():
	description = "QUARTERLY INCOME +$500.\nINCREASE QUARTERLY INCOME BY +$500 EVERY YEAR"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	if main_screen.active_skills.has(39) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 3:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.add_income += 500
	main_screen.income += 500
