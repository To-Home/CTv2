extends Skill


func setup_desc():
	description = "EVERY MONTH, ANALYST WILL FORECAST THE BIGGEST LOSER IN YOUR WISHLIST"


func check() -> bool:

		return true
		
func skill_effect():
	main_screen.shorts_enabled = true
	pass
