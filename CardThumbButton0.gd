extends Button

class_name cardthumbbutton


var mainscreen : main
var myindex : int


@onready var skill_tooltip = $SkillTooltip

@onready var tooltip_name = $SkillTooltip/TooltipName
@onready var tooltip_cost = $SkillTooltip/TooltipCost
@onready var tooltip_desc = $SkillTooltip/TooltipDesc
@onready var desc_tooltip_frame = $SkillTooltip/TooltipTitleHolder/DescTooltipFrame
@onready var grey_block = $GreyBlock

func _on_mouse_entered():
	
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		skill_tooltip.visible = true
		
		grey_block.visible = false
		
		if myindex != null:
			skill_tooltip.visible = true
			tooltip_name.text = "[right][b]" + str(ItemDic.norm_items[str(myindex)]["name"])
			
			var direction : String = "↗"
			
			if ItemDic.norm_items[str(myindex)]["cost_dir"] == 1:
				direction = "🠉"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == -1:
				direction = "🠋"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == 0:
				direction = "🠊"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == 999:
				direction = "🠊?"
				
			if ItemDic.norm_items[str(myindex)]["cost"] > 1:
				tooltip_cost.text = "[right]" + str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICKS "  + str(direction)
			else:
				tooltip_cost.text = "[right]" + str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICK " + str(direction)
			
			var c = Callable(ItemDic, "setup_desc_" + str(myindex))
			tooltip_desc.text = c.call(mainscreen, self)
			
			desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
			skill_tooltip.size.y = desc_tooltip_frame.size.y + 105
			skill_tooltip.global_position.y = self.global_position.y
			#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]


func _on_mouse_exited():
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	skill_tooltip.visible = false
	
	grey_block.visible = true
