extends Skill


func setup_desc():
	description = "EVERY MONTH, ANALYST WILL FORECAST THE BIGGEST LOSER IN YOUR WISHLIST"


func setup_desc_for_load():
	setup_desc()
	
func check() -> bool:
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level == 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.shorts_enabled = true
	pass
