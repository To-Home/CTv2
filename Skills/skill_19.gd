extends Skill




func setup_desc():
	description = "+5 MAX EXCITEMENT WHEN TRADE RETURNED 10%+\n(TRIGGERS ONLY ONCE A MONTH)"



func setup_desc_for_load():
	setup_desc()
	
	
func check() -> bool:
	if main_screen.active_skills.has(18) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level != 0:# and main_screen.level > 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.profit_excitement_boost += 4
