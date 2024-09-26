extends Skill




func setup_desc():
	description = "LOAN LIMITS WILL ALWAYS BE DOUBLED"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.loan_limit_mult += 1
