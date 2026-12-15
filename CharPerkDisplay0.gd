extends Button


class_name temp_perk



@onready var passive_tooltip_1 = $PassiveTooltip1
@onready var tooltip_title_holder = $PassiveTooltip1/TooltipTitleHolder
@onready var name_tooltip = $PassiveTooltip1/TooltipTitleHolder/NameTooltip
@onready var texture_rect_5 = $PassiveTooltip1/TooltipTitleHolder/TextureRect5
@onready var passive_desc_tooltip_frame_1 = $PassiveTooltip1/TooltipTitleHolder/PassiveDescTooltipFrame1
@onready var texture_rect = $PassiveTooltip1/TooltipTitleHolder/TextureRect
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

@export var myindex = 2002

func _input(event):
	if event.is_action_pressed("scroll_up") or event.is_action_pressed("scroll_down"):
		#cover_box_click.visible = false

		passive_tooltip_1.visible = false
		
func setup_tooltip():
	passive_tooltip_1.visible = true
	passive_tooltip_name_1.text = "[b]" + tr(str(PassiveDic.norm_items[str(myindex)]["name"]))




	var c = Callable(PassiveDic, "setup_desc_" + str(myindex))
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

		setup_textsizes()
		
func _on_mouse_exited():
	passive_tooltip_1.visible = false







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
	adjust_font_size(tooltip_desc_tag, 16, 8, 60)
	print("xxxxxxx", passive_tooltip_name_1.text)
	adjust_font_size(passive_tooltip_name_1, 20, 8, 14)
	


func _on_focus_entered():
	var x = get_parent().get_parent()
	
	if x is ScrollContainer:
		x.ensure_control_visible(self)
		
	_on_mouse_entered()
	
	
	


func _on_focus_exited():
	_on_mouse_exited()
	



var custom_gallery_mode = false
var custom_selected_mode = false
var custom_perk_key


func _on_pressed():
	if custom_gallery_mode == true and myindex != 999 and myindex < 10000:
		for x in start_screen.custom_perks.size() + 1:
			if start_screen.custom_perks.has(str(x)) == false:
				start_screen.custom_perks[str(x)] = {"id": myindex,"stack": PassiveDic.norm_items[str(myindex)]["start_stack"], "alt_stack": 0}
				break
					
		start_screen.update_custom_perk_display()
		
	elif custom_selected_mode == true and myindex < 10000:
		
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
		
		start_screen.custom_perks.erase(custom_perk_key)
		
		self.queue_free()
