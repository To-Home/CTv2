extends Skill




func setup_desc():
	description = "STOCKS EXPECTED TO FLUCTUATE WILL BE FOREWARNED EVERY MONTH"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level == 0:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.insider_1_enabled = true
	main_screen.insider_rate = 0.10
