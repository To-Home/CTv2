extends Control


class_name inven

@onready var grid_container = $InventorySlots/GridContainer
@onready var inven_item_0 = $InventorySlots/GridContainer/InvenItem0
@onready var desc_holder = $DescHolder

var mainscreen : main


func _ready():
	mainscreen.inven_node = self
	

func refresh_inventory():
	var n = 1
	
	if grid_container.get_child_count() >= 2:
		for x in grid_container.get_child_count()-1:
			var target = grid_container.get_child(n)
			target.queue_free()
			n += 1
	
	n = 0
	if 	mainscreen.myitems_id.size() < 10:
		for x in mainscreen.myitems_id:
			var target : invenitemslot = inven_item_0.duplicate()
			inven_item_0.add_sibling(target)
			grid_container.move_child(target, 1)
			
			var index = mainscreen.myitems_id[n]
			
			target.myindex = index
			target.mainscreen = self.mainscreen
			target.inventory = self
			target.visible = true
			
			
			target.inven_thumbnail.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
			n += 1
	else:
		for x in 10:
			var target : invenitemslot = inven_item_0.duplicate()
			inven_item_0.add_sibling(target)
			grid_container.move_child(target, 1)
			
			var index = mainscreen.myitems_id[n]
			
			target.myindex = index
			target.mainscreen = self.mainscreen
			target.inventory = self
			target.visible = true
			
			
			target.inven_thumbnail.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
			n += 1
		
func _on_tree_exiting():
	mainscreen.inven_node = null
