extends Skill




func setup_desc():
	description = "GAIN THREE EXTRA SP FOR OBJECTIVE REWARDS"

func setup_desc_for_load():
	setup_desc()
	
func check() -> bool:
	
	
	
	if main_screen.active_skills.has(53) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 2:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.bonus_reward_mult += 3

