extends Node2D


var language_name = ["English" , "Korean"]
var language_code = ["en","kr"]


@onready var main_screen = $".."


#func _input(event):
#	if event.is_action_pressed("ui_text_indent"):
#		print("indent")
#		TranslationServer.set_locale("en")
#		update_text()
#
#	if event.is_action_pressed("ui_redo"):
#		print("redo")
#		TranslationServer.set_locale("kr")
#		update_text()
#
#func update_text():
#	main_screen.wishlist_title.text = tr("WISHLISTS ") + str(main_screen.all_stocks.size()) + "/" + str(main_screen.max_stock_current)
