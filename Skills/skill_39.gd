extends Skill




func setup_desc():
	description = "QUARTERLY INCOME +$100.\nINCREASE QUARTERLY INCOME BY +$100 EVERY YEAR"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	if main_screen.active_skills.has(38) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.add_income += 100
	main_screen.income += 100
