extends Skill


func check() -> bool:

		return false
		
func skill_effect():
	main_screen.max_stock_current += 1
