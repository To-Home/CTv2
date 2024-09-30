extends Skill



func setup_desc():
	description = "AFTER LOSING [color=firebrick]10%+[/color] IN TRADE, FORECAST RANDOM STOCK PRICE."


func check() -> bool:

		return true
		
func skill_effect():
	main_screen.second_wind_enabled = true
