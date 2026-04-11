extends Button






@onready var texture_rect = $TextureRect
@onready var passive_tooltip_1 = $PassiveTooltip1
@onready var tooltip_title_holder = $PassiveTooltip1/TooltipTitleHolder
@onready var name_tooltip = $PassiveTooltip1/TooltipTitleHolder/NameTooltip
@onready var texture_rect_5 = $PassiveTooltip1/TooltipTitleHolder/TextureRect5
@onready var passive_desc_tooltip_frame_1 = $PassiveTooltip1/TooltipTitleHolder/PassiveDescTooltipFrame1
@onready var texture_rect_2 = $PassiveTooltip1/TooltipTitleHolder/TextureRect2
@onready var texture_rect_3 = $PassiveTooltip1/TooltipTitleHolder/TextureRect3
@onready var tooltip_name_tag = $PassiveTooltip1/TooltipNameTag
@onready var tooltip_desc_tag = $PassiveTooltip1/TooltipDescTag
@onready var tooltip_cost_tag = $PassiveTooltip1/TooltipCostTag
@onready var passive_tooltip_name_1 = $PassiveTooltip1/PassiveTooltipName1
@onready var passive_tooltip_cost_1 = $PassiveTooltip1/PassiveTooltipCost1
@onready var passive_tooltip_desc_1 = $PassiveTooltip1/PassiveTooltipDesc1


#@onready var start_screen = $"../../../../../../../.."

@export var start_screen : Node2D

@export var myindex = 999

func _input(event):
	if event.is_action_pressed("scroll_up") or event.is_action_pressed("scroll_down"):
		#cover_box_click.visible = false

		passive_tooltip_1.visible = false
		
func setup_tooltip():
	passive_tooltip_1.visible = true
	passive_tooltip_name_1.text = "[b]" + tr(str(PillsDic.norm_items[str(myindex)]["name"]))




	var c = Callable(PillsDic, "setup_desc_" + str(myindex))
	passive_tooltip_desc_1.text = c.call()
	passive_tooltip_desc_1.text = start_screen.format_text(passive_tooltip_desc_1.text)
	
	passive_tooltip_desc_1.text = await start_screen.wrap_text(passive_tooltip_desc_1)
	
	
	
	passive_desc_tooltip_frame_1.size.y = passive_tooltip_desc_1.get_content_height() + 20
	passive_tooltip_1.size.y = passive_desc_tooltip_frame_1.size.y + 60

	

func _on_mouse_entered():
	if passive_tooltip_1.visible == false:
		
		setup_tooltip()
		
		#my_tooltip = skill_tooltip.duplicate()
		
		#skill_tooltip.visible = false
		
		#my_tooltip.reparent(self)
		
		passive_tooltip_1.global_position = self.global_position
	
		passive_tooltip_1.position.y -= passive_tooltip_1.size.y + 10
		
		passive_tooltip_1.visible = true


func _on_mouse_exited():
	passive_tooltip_1.visible = false


func _on_focus_entered():
	_on_mouse_entered()


func _on_focus_exited():
	_on_mouse_exited()
