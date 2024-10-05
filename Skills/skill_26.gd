extends Skill




func setup_desc():
	description = "INCREASE MAX HEALTH BY \n[color=green]+10%[/color] (+" + str(main_screen.max_health*0.1) + ")"
func setup_desc_for_load():
	description = "INCREASE MAX HEALTH BY \n[color=green]+10%[/color]"


func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0 and main_screen.active_skills.has(self.skill_id) == false:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.max_health += main_screen.max_health * 0.1
