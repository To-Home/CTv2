extends Skill




func setup_desc():
	description = "LUCK +5"

func setup_desc_for_load():
	setup_desc()
	
func check() -> bool:
	
	
	
	if main_screen.level > 0:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.luck += 5
