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
	
	
	
	var n = 0
	type_desc.text = ""
	for x in ItemDic.norm_items[str(myindex)]["brand"].size():
		if n == 0:
			type_desc.text += tr(ItemDic.norm_items[str(myindex)]["brand"][n])
		else:
			type_desc.text += ", " + tr(ItemDic.norm_items[str(myindex)]["brand"][n])
		
		n += 1
		
	tooltip_desc.text = start_screen.format_text(tooltip_desc.text)
	type_desc.text = start_screen.format_text(type_desc.text)
	
	tooltip_desc.text = await start_screen.wrap_text(tooltip_desc)
	
	desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
	skill_tooltip.size.y = desc_tooltip_frame.size.y + 110
	
	skill_tooltip.global_position = self.global_position
	
	if custom_selected_mode == false:
		skill_tooltip.position.y -= skill_tooltip.size.y + 10
	else:
		skill_tooltip.position.x += self.size.x + 10

var my_tooltip = null

func _on_mouse_entered():

	if skill_tooltip.visible == false:
		
		setup_tooltip()
		
		#my_tooltip = skill_tooltip.duplicate()
		
		#skill_tooltip.visible = false
		
		#my_tooltip.reparent(self)
		
		skill_tooltip.global_position = self.global_position
	
		if custom_selected_mode == false:
			skill_tooltip.position.y -= skill_tooltip.size.y + 10
		else:
			skill_tooltip.position.x += self.size.x + 10
		
		skill_tooltip.visible = true
		
		setup_textsizes()
		
#	else:
#		skill_tooltip.visible = true
	
	

func _on_mouse_exited():

	
	#if my_tooltip != null:
	skill_tooltip.visible = false




func adjust_font_size(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
		original_size = target.get_theme_font_size("bold_font_size")
	
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
		target.add_theme_font_size_override("bold_font_size", original_size)
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	#print("BBBBBBBB get_content_height, ", target.get_content_height())
	#
	target.text = initial_text
	
	#print("BBBBBBBB linecount, ", target.get_line_count())
	
	
	if target.get_line_count() > 1:
		var x = 0
		#print("BBBBBBBB2")
		while target.get_line_count() > 1 and target.get_theme_font_size("normal_font_size") > minimum_size:
			#print("BBBBBBBB3")
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			target.add_theme_font_size_override("bold_font_size", original_size - x)
			x += 1
			#print("BBBBBBBB font size ", target.get_theme_font_size("normal_font_size"))
			
	var new_offset = target.size.y - target.get_content_height()
	
	
		
	target.position.y += (new_offset - initial_offset) / 2	

func setup_textsizes():
	adjust_font_size(tooltip_name_tag, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag, 16, 8, 105)
	adjust_font_size(type_tag, 16, 8, 16)
	adjust_font_size(tooltip_name, 20, 8, 14)
	adjust_font_size(type_desc, 16, 8, 17)



func _on_focus_entered():
	var x = get_parent().get_parent()
	
	if x is ScrollContainer:
		x.ensure_control_visible(self)
		
	_on_mouse_entered()
	
	
		

func _on_focus_exited():
	_on_mouse_exited()
	


var custom_gallery_mode = false
var custom_selected_mode = false
var custom_deck_key

func _on_pressed():
	if custom_gallery_mode == true and myindex != 999:
		for x in start_screen.custom_deck.size() + 1:
			if start_screen.custom_deck.has(str(x)) == false:
				start_screen.custom_deck[str(x)] = {"index": myindex,"stack": ItemDic.norm_items[str(myindex)]["start_stack"], "tags": {}, "level": 0}
				break
					
		start_screen.update_custom_deck_display()
		
	elif custom_selected_mode == true:
#		var delete_target = ""
#
#		for x in start_screen.char_cards_container.get_children():
#			if start_screen.custom_deck[x]["index"] == myindex:
#				delete_target = x
#
#
#
#
#		start_screen.custom_deck.erase(delete_target)
		
		start_screen.custom_deck.erase(custom_deck_key)
		
		self.queue_free()
		
