extends Control


class_name basic_tooltip

@onready var tooltip_desc = $Control/TooltipOutsideFrame/Desc/DescFrame/TooltipDesc
@onready var desc_frame = $Control/TooltipOutsideFrame/Desc/DescFrame
@onready var tooltip_outside_frame = $Control/TooltipOutsideFrame
@onready var tooltip_arrow = $Control/TooltipOutsideFrame/tooltipArrow
@onready var tooltip_arrow_down_right = $Control/TooltipOutsideFrame/tooltipArrowDownRight

var mainscreen : main



func setup_tooltip(desc: String = "", newposition: Vector2 = Vector2.ZERO):
	if mainscreen.bigger_tooltips == true:
		self.scale.x = 1.2
		self.scale.y = 1.2
	
	
	self.global_position = newposition
	
	desc = mainscreen.format_text(desc)
	tooltip_desc.text = desc

	tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
	
	
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tooltip_outside_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	tooltip_outside_frame.position.y = 0 - (tooltip_outside_frame.size.y + 35)
	tooltip_arrow.position.y = (tooltip_outside_frame.size.y)
	
	self.visible = true


@onready var tooltip_arrow_down_left = $Control/TooltipOutsideFrame/tooltipArrowDownLeft
func setup_tooltip_top_right(desc: String = "", newposition: Vector2 = Vector2.ZERO):
	if mainscreen.bigger_tooltips == true:
		self.scale.x = 1.2
		self.scale.y = 1.2
	
	
	self.global_position = newposition
	
	desc = mainscreen.format_text(desc)
	tooltip_desc.text = desc

	tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
	
	
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tooltip_outside_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	tooltip_outside_frame.position.y = 0 - (tooltip_outside_frame.size.y + 35)
	tooltip_arrow.position.y = (tooltip_outside_frame.size.y)
	tooltip_arrow_down_left.position.y = (tooltip_outside_frame.size.y)
	
	tooltip_outside_frame.position.x += (tooltip_outside_frame.size.x / 2) - 20
	#tooltiparrow.positio
	tooltip_arrow.visible = false
	tooltip_arrow_down_left.visible = true
	
	self.visible = true


func setup_tooltip_top_left(desc: String = "", newposition: Vector2 = Vector2.ZERO):
	if mainscreen.bigger_tooltips == true:
		self.scale.x = 1.2
		self.scale.y = 1.2
	
	
	self.global_position = newposition
	
	desc = mainscreen.format_text(desc)
	tooltip_desc.text = desc

	tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
	
	
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tooltip_outside_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	tooltip_outside_frame.position.y = 0 - (tooltip_outside_frame.size.y + 35)
	tooltip_arrow.position.y = (tooltip_outside_frame.size.y)
	tooltip_arrow_down_right.position.y = (tooltip_outside_frame.size.y)
	
	tooltip_outside_frame.position.x -= (tooltip_outside_frame.size.x / 2) - 20
	#tooltiparrow.positio
	tooltip_arrow.visible = false
	tooltip_arrow_down_right.visible = true
	
	self.visible = true


@onready var tooltip_arrow_left = $Control/TooltipOutsideFrame/tooltipArrowLeft

func setup_tooltip_left(desc: String = "", newposition: Vector2 = Vector2.ZERO):
	if mainscreen.bigger_tooltips == true:
		self.scale.x = 1.2
		self.scale.y = 1.2
	
	tooltip_arrow.visible = false
	tooltip_arrow_left.visible = true
	self.global_position = newposition
	self.global_position.x -= tooltip_outside_frame.size.x/2 + 40
	
	
	desc = mainscreen.format_text(desc)
	tooltip_desc.text = desc

	tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
	
	
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tooltip_outside_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	#tooltip_outside_frame.position.y = 0 - (tooltip_outside_frame.size.y + 35)
	#tooltip_arrow.position.y = (tooltip_outside_frame.size.y)
	
	
	
	self.global_position.y = newposition.y - (tooltip_outside_frame.size.y/2)
	
	tooltip_arrow_left.position.y = tooltip_outside_frame.size.y/2
	
	
	self.visible = true
