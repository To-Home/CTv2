extends Skill




func setup_desc():
	description = "INCREASE MAX SANITY BY \n[color=green]+30%[/color] (+" + str(main_screen.max_sanity*0.3) + ")"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.max_sanity += main_screen.max_sanity * 0.3
