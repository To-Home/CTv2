extends Skill




func setup_desc():
	description = "+15% QUARTERLY INCOME WHEN TRADE RETURNED 20%+\n(TRIGGERS ONLY ONCE A MONTH)"



func setup_desc_for_load():
	setup_desc()
	
	
func check() -> bool:
	if main_screen.active_skills.has(42) == true and main_screen.active_skills.has(self.skill_id) == false and main_screen.level != 0:# and main_screen.level > 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.profit_income_boost + 0.05
