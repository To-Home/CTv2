extends Skill




func setup_desc():
	description = "ALL QUARTERLY INCOME AND DIVIDENDS MULTIPLIED BY 1.5x"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	if main_screen.active_skills.has(35) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 2:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.dividend_mult *= 1.5
	main_screen.income_mult *= 1.5
