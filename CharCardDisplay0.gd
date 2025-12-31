extends Button

class_name temp_skill


@export var myindex : int = 1000


#@onready var start_screen = $"../../../../../../../.."

@export var start_screen : Node2D

@onready var skill_tooltip = $SkillTooltip
@onready var tooltip_title_holder = $SkillTooltip/TooltipTitleHolder
@onready var name_tooltip_frame = $SkillTooltip/TooltipTitleHolder/NameTooltipFrame
@onready var texture_rect = $SkillTooltip/TooltipTitleHolder/TextureRect
@onready var texture_rect_3 = $SkillTooltip/TooltipTitleHolder/TextureRect3
@onready var desc_tooltip_frame = $SkillTooltip/TooltipTitleHolder/DescTooltipFrame
@onready var tooltip_name_tag = $SkillTooltip/TooltipNameTag
@onready var tooltip_name = $SkillTooltip/TooltipName
@onready var tooltip_desc_tag = $SkillTooltip/TooltipDescTag
@onready var tooltip_desc = $SkillTooltip/TooltipDesc
@onready var type = $SkillTooltip/Type
@onready var type_panel_frame = $SkillTooltip/Type/TypePanelFrame
@onready var type_tag = $SkillTooltip/Type/TypeTag
@onready var type_desc = $SkillTooltip/Type/TypeDesc

func _input(event):
	if event.is_action_pressed("scroll_up") or event.is_action_pressed("scroll_down"):
		#cover_box_click.visible = false

		skill_tooltip.visible = false


func setup_tooltip():
	skill_tooltip.visible = true

	tooltip_name.text = "[b]" + tr(str(ItemDic.norm_items[str(myindex)]["name"]))

	
	var c = Callable(ItemDic, "setup_desc_" + str(myindex))
	tooltip_desc.text = c.call()
	
	type_desc.text = start_screen.format_text(type_desc.text)
	
	desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
	skill_tooltip.size.y = desc_tooltip_frame.size.y + 110
	
	var n = 0
	type_desc.text = ""
	for x in ItemDic.norm_items[str(myindex)]["brand"].size():
		if n == 0:
			type_desc.text += ItemDic.norm_items[str(myindex)]["brand"][n]
		else:
			type_desc.text += ", " + ItemDic.norm_items[str(myindex)]["brand"][n]
		
		n += 1
		
	tooltip_desc.text = start_screen.format_text(tooltip_desc.text)
	type_desc.text = start_screen.format_text(type_desc.text)
	
	tooltip_desc.text = await start_screen.wrap_text(tooltip_desc)
	
	
	skill_tooltip.global_position = self.global_position
	
	skill_tooltip.position.y -= skill_tooltip.size.y + 10


var my_tooltip = null

func _on_mouse_entered():

	if skill_tooltip.visible == false:
		
		setup_tooltip()
		
		#my_tooltip = skill_tooltip.duplicate()
		
		#skill_tooltip.visible = false
		
		#my_tooltip.reparent(self)
		
		skill_tooltip.global_position = self.global_position
	
		skill_tooltip.position.y -= skill_tooltip.size.y + 10
		
		skill_tooltip.visible = true
	
#	else:
#		skill_tooltip.visible = true
	
	

func _on_mouse_exited():

	
	#if my_tooltip != null:
	skill_tooltip.visible = false
