extends Control


var language_name = ["English" , "Korean"]
var language_code = ["en","kr"]


@onready var main_screen = $".."
@onready var start_screen = $".."


#func _input(event):
#	if event.is_action_pressed("ui_text_indent"):
#		print("indent")
#		TranslationServer.set_locale("en")
##		update_text()
#
#	if event.is_action_pressed("k"):
#		print("k pressed")
#		TranslationServer.set_locale("ko")
##		update_text()
#

	
	
#func update_text():
#	main_screen.wishlist_title.text = tr("WISHLISTS ") + str(main_screen.all_stocks.size()) + "/" + str(main_screen.max_stock_current)
