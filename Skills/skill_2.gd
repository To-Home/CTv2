extends Skill



func setup_desc():
	description = "AFTER LOSING MORE THAN [color=firebrick]-10%[/color] IN TRADE, FORECAST RANDOM STOCK PRICE."


func setup_desc_for_load():
	setup_desc()
	

func check() -> bool:
	if main_screen.active_skills.has(self.skill_id) == false and main_screen.level > 0:
		return true
	else:
		return false
		
func skill_effect():
	main_screen.second_wind_enabled = true
