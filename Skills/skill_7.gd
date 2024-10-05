extends Skill




func setup_desc():
	description = "REROLL +1\nMAX STATS +10\nLUCK +1\nINCOME +500"

func setup_desc_for_load():
	setup_desc()

func check() -> bool:
	
	
	
#	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
#		return true
#	else:
#		return false
	
	return false
		
		
func skill_effect():
	main_screen.max_skill_reroll_count += 1
	main_screen.max_health += 10
	main_screen.max_sanity += 10
	main_screen.max_excitement += 10
	main_screen.max_reputation += 10
	main_screen.income += 500
