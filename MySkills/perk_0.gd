extends Button

class_name PerkButton

@onready var perk_thumbnail = $PerkThumbnail
@onready var animation_player = $AnimationPlayer

var mainscreen : main
var myindex

func added_main():
	pass
	
func trigger():
	var c = Callable(PerkDic, "active_perk_" + str(myindex))
	c.call(mainscreen, self)

func wiggle():
	animation_player.play("wiggle")


func setup():
	
	
	if myindex != null:
		print(str(myindex) + "myindex")
		var c = Callable(PerkDic, "on_perk_" + str(myindex))
		c.call(mainscreen, self)
	
		perk_thumbnail.texture = PerkDic.norm_items[str(myindex)]["thumbnail"]




@onready var perk_tooltip = $PerkTooltip

@onready var perk_tooltip_name = $PerkTooltip/PerkTooltipName
@onready var perk_tooltip_desc = $PerkTooltip/PerkTooltipDesc
@onready var perk_desc_tooltip_frame = $PerkTooltip/TooltipTitleHolder/PerkDescTooltipFrame

func _on_mouse_entered():
	if myindex != null:
		perk_tooltip.visible = true
		perk_tooltip_name.text = "[b]" + str(PerkDic.norm_items[str(myindex)]["name"])
		

		
		
		var c = Callable(PerkDic, "setup_desc_" + str(myindex))
		perk_tooltip_desc.text = c.call(mainscreen, self)
		
		perk_desc_tooltip_frame.size.y = perk_tooltip_desc.get_content_height() + 15
		perk_tooltip.size.y = perk_desc_tooltip_frame.size.y + 58
		#perk_tooltip.global_position.y = self.global_position.y - (perk_tooltip.size.y + 20)



func _on_mouse_exited():
	perk_tooltip.visible = false
