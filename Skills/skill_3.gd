extends Skill


func check() -> bool:

		return false
		
func skill_effect():
	main_screen.love_level += 20
	main_screen.love_health_modifier += 20
	pass
