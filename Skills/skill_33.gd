extends Skill




func setup_desc():
	description = "INCREASE MAX REPUTATION BY \n[color=green]+20%[/color] (+" + str(main_screen.max_reputation*0.2) + ")"

func setup_desc_for_load():
	description = "INCREASE MAX REPUTATION BY \n[color=green]+20%[/color]"

func check() -> bool:
	
	
	
	if main_screen.active_skills.has(32) == true and main_screen.level > 0 and main_screen.active_skills.has(self.skill_id) == false:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.max_reputation += main_screen.max_reputation * 0.2
