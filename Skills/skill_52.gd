extends Skill




func setup_desc():
	description = "WINNING IN GAMBLING GRANTS YOU EXP EQUAL TO THE MONEY EARNED"

func setup_desc_for_load():
	setup_desc()
	
func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 2:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.consilience = true
