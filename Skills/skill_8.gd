extends Skill




func setup_desc():
	description = "IMMEDIATELY GAIN [color=green]+$" + str(main_screen.today_age*main_screen.today_age*main_screen.today_age/2) + "\n\n[/color](AMOUNT SCALED WITH AGE)"

func setup_desc_for_load():
	description = "IMMEDIATELY GAIN CASH BASED ON AGE. \n\n(AMOUNT HAS SCALED WITH AGE)"

func check() -> bool:
	
	
	
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
		return true
	else:
		return false
	
	
		
		
func skill_effect():
	main_screen.balance += (main_screen.today_age*main_screen.today_age*main_screen.today_age)/2
