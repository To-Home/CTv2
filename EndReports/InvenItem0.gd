extends Button

class_name invenitemslot

var mainscreen : main
var inventory : inven

var myindex
@onready var inven_thumbnail = $InvenThumbnail


func _on_pressed():
	var x = load("res://EndReports/item_info_popup.tscn")
	var desc = x.instantiate()
	
	desc.is_shop_popup = false
	
	mainscreen.inven_info_holder.add_child(desc)
	
	desc.item_index = myindex
	desc.mainscreen = self.mainscreen
	
