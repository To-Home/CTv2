extends Skill




func setup_desc():
	description = "TIME SLIPS ARE TWICE 'EVEN MORE' EFFECTIVE"

func setup_desc_for_load():
	setup_desc()
	
func check() -> bool:
	
	
	
	if main_screen.active_skills.has(56) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 3:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.time_slip_mult *= 2

