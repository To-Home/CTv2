extends Skill




func setup_desc():
	description = "INCREASE MAX EXCITEMENT BY \n[color=green]+50%[/color] (+" + str(main_screen.max_excitement*0.5) + ")"
func setup_desc_for_load():
	description = "INCREASE MAX EXCITEMENT BY \n[color=green]+50%[/color]"


func check() -> bool:
	
	
	
	if main_screen.active_skills.has(30) == true and main_screen.level > 5 and main_screen.active_skills.has(self.skill_id) == false:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.max_excitement += main_screen.max_excitement * 0.5
