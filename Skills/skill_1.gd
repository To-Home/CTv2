extends Skill




func setup_desc():
	description = "GET PRICE PREDICTIONS FROM THE ORACLE. ITS TIPS ARE `MOSTLY' CORRECT."



func setup_desc_for_load():
	setup_desc()
	
	
func check() -> bool:
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level == 0:# and main_screen.level > 0:
		return true
	else:
		return false
		
	#return false
		
func skill_effect():
	main_screen.sixth_sense_enabled = true
	main_screen.sixth_sense_value = 0
	pass
