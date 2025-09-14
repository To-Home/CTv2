extends TextureRect

class_name poolicon

@onready var current_pool_tooltip = $CurrentPoolTooltip


@onready var current_pool_tooltip_descbox = $CurrentPoolTooltip/TooltipTitleHolder/CurrentPoolTooltipDescbox
@onready var current_pool_tooltip_desc = $CurrentPoolTooltip/CurrentPoolTooltipDesc

var myid : int

var mainscreen : main

func setup_self():
	self.pivot_offset = Vector2(16,16)
	var temp = "xxx TYPE CARDS MAY SPAWN IN THE SELECTION"
	temp = temp.replace("xxx", ItemDic.type_data[str(myid)]["short_name"])
	
	current_pool_tooltip_desc.text = mainscreen.format_text(temp)
	
	self.texture = ItemDic.type_data[str(myid)]["thumbnail"]
	
	current_pool_tooltip_descbox.size.y = current_pool_tooltip_desc.get_content_height() + 15
	current_pool_tooltip.size.y = current_pool_tooltip_descbox.size.y + 15
	

func _on_mouse_entered():
	#print("AHHHHHHHHHHHHHHHH")
	self.modulate = Color.html("ffffff")
	self.scale = Vector2(1.1, 1.1)
	current_pool_tooltip.visible = true


func _on_mouse_exited():
	self.modulate = Color.html("909090")
	self.scale = Vector2(1.0, 1.0)
	current_pool_tooltip.visible = false
