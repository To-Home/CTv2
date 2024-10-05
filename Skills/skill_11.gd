extends Skill




func setup_desc():
	description = "EARN DIVIDENDS EVERY MONTH. DIVIEND YEILD SCALES WITH HOLDING PERIOD."
	
func setup_desc_for_load():
	setup_desc()
	
	
func check() -> bool:
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level == 0:# and main_screen.level > 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.stability_enabled = true
	main_screen.track_ownership_dur = true
	pass
