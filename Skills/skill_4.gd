extends Skill




func setup_desc():
	description = "SINGLE DAY DROPS SHARPER THAN \n[color=firebrick]`-15%'[/color] \nWILL BE FOREWARNED"

func setup_desc_for_load():
	setup_desc()
func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.active_skills.has(5) == false:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.skill_bullet_dodge_1_enabled = true
	main_screen.skill_bullet_dodge_rate = 0.15
