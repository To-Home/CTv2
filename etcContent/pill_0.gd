extends Control

class_name pill

@onready var pill_image = $PillImage
@onready var image_clip = $PillImage/ImageClip
@onready var interact_button = $InteractButton

@onready var animation_player = $AnimationPlayer

var mousein = false
var myindex
@export var mainscreen : main:
	set(value):
		mainscreen = value
		
		if mainscreen.is_controller == true:
			mainscreen.recursive_update_button_focus(self, 2)


@onready var pill_tooltip = $PillTooltip
@onready var pill_desc_tooltip_frame = $PillTooltip/TooltipTitleHolder/PillDescTooltipFrame
@onready var pill_tooltip_name = $PillTooltip/PillTooltipName
@onready var pill_tooltip_desc = $PillTooltip/PillTooltipDesc


func _on_pill_image_mouse_entered():
	image_clip.visible = false
	mousein = true
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		self.z_index = 1
	
	if myindex != null and interact_button.visible == false:
		pill_tooltip.visible = true
		pill_tooltip_name.text = "[b]" + tr(str(PillsDic.norm_items[str(myindex)]["name"]))
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(myindex))
		pill_tooltip_desc.text = c.call(mainscreen, self)
		pill_tooltip_desc.text = mainscreen.format_text(pill_tooltip_desc.text)
		pill_tooltip_desc.text = await mainscreen.wrap_text(pill_tooltip_desc)
		
		pill_desc_tooltip_frame.size.y = pill_tooltip_desc.get_content_height() + 18
		pill_tooltip.size.y = pill_desc_tooltip_frame.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)

		setup_text_ui()
		
	
func _on_pill_image_mouse_exited():
	if interact_button.visible == false:
		image_clip.visible = true
		

		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
	mousein = false
	
	pill_tooltip.visible = false
	
@onready var use_button = $InteractButton/UseButton
@onready var sell_button = $InteractButton/SellButton

var is_disabled = false

func _input(event):
	if myindex != null:	
		
		if event.is_action_released("right_click") or event.is_action_pressed("ControllerCancel"):
			if interact_button.visible == true:
				interact_button.visible = false
			
		if event.is_action_released("left_click"):
			pressed_pill()
			
				

func pressed_pill():
	if mousein == true and is_disabled == false and myindex != null:
		
		if interact_button.visible == false:
			audio_pill_click.play()
			for x in mainscreen.all_pill_buttons:
				x.interact_button.visible = false
			interact_button.visible = true
			
			sell_button.text = tr("SELL (+") + str(mainscreen.pill_sell_price) + ")"
			
			var c = Callable(PillsDic, "can_use_" + str(myindex))
			
			if c.call(mainscreen, self) == true:
				use_button.disabled = false
			else:
				use_button.disabled = true
			
			pill_tooltip.visible = false
			
		else:
			var tween = self.create_tween()
			tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
			
			self.z_index = 0
			interact_button.visible = false
			image_clip.visible = true
			
	else:
		
		if self.scale > Vector2(1,1):
		
			var tween = self.create_tween()
			tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))

		self.z_index = 0
		interact_button.visible = false
		image_clip.visible = true


@onready var audio_pill_use = $AudioPillUse
@onready var audio_pill_delete = $AudioPillDelete
@onready var audio_pill_click = $AudioPillClick


var last_index

func use_pill():
	
	mainscreen.pill_used.emit()
	
	animation_player.play("Shake")
	
	
	last_index = myindex
	
	
	
	mainscreen.all_pill_indexes.erase(myindex)
	
	myindex = null
	interact_button.visible = false
	setup()
	mainscreen.pill_hbox.move_child(self, 0)
	
	var c = Callable(PillsDic, "active_pill_" + str(last_index))
	c.call(mainscreen, self)
	
	await animation_player.animation_finished
	
	
	
	
	
	
func setup():
	if myindex != null:
		print(str(myindex) + "myindex")	
		pill_image.texture = PillsDic.norm_items[str(myindex)]["thumbnail"]
	else:
		pill_image.texture = load("res://Graphics/UI/consumable/empty1.png")


func _on_sell_button_pressed():
	
	mainscreen.tokens += mainscreen.pill_sell_price#PillsDic.norm_items[str(myindex)]["sellcost"] * mainscreen.sell_price_mult
	
	audio_pill_delete.play()
	
	mainscreen.all_pill_indexes.erase(myindex)
	
	myindex = null
	interact_button.visible = false
	
	setup()
	
	mainscreen.pill_hbox.move_child(self, 0)
	


func _on_use_button_pressed():
	audio_pill_use.play()
	
	use_pill()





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

func adjust_font_size_multline(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0, initial_size = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
	
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset : float = 0
	
	if initial_size != 0:
		initial_size = target.size.y
	
	print("xxxxx 1; ", target)
	
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	print("xxxxx size ; ", target.size.y)
	print("xxxxx height ; ", target.get_content_height())
	print("xxxxx ini offset ; ", initial_offset)
	
	target.text = initial_text
	
	
#	var max_line = 1
#
#	max_line += target.text.count(" ")
#
#
	
	if target.get_content_height() > initial_size:
		
		
		var x = 0
		
		if target.text.count(" ") == 1:
			print("xxxxx 2")
			target.text = target.text.replace(" ", "\n")
		
		while target.get_content_height() > initial_size and target.get_theme_font_size("normal_font_size") > minimum_size:
			print("xxxxx 3")
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			x += 1
			print("xxxxx height ", target.get_content_height())
			print("xxxxx size", initial_size)
			
	var new_offset = initial_size - target.get_content_height()
	
	target.position.y += (new_offset - initial_offset) / 2
	
	print("xxxxx position diff ", (new_offset - initial_offset) / 2)
	
	
	print("xxxxx position ", target.position.y)
	
func adjust_font_size_button(target: Button, original_font_size: int = 0, original_size : int = 0, max_size : int = 999):
	if original_font_size == 0:
		target.get_theme_font_size("font_size")
		#original_size = target.get_theme_font_size("normal_font_size")
	else:
		target.add_theme_font_size_override("font_size", original_font_size)
	
	var initial_size = original_size
	var initial_text : String = target.text
	var initial_offset = 0
	

	if target.size.x > max_size:
		var x = 0
		while target.size.x > max_size and target.get_theme_font_size("font_size") > 8:
			target.add_theme_font_size_override("font_size", original_font_size - x)
			x += 1
			target.size.x = 0
	else:
		target.size.x = original_size


@onready var tooltip_name_tag = $PillTooltip/TooltipNameTag
@onready var tooltip_desc_tag = $PillTooltip/TooltipDescTag


func setup_text_ui():
	adjust_font_size(tooltip_name_tag, 16, 8, 17)
	adjust_font_size(tooltip_desc_tag, 16, 8, 59)
	adjust_font_size(pill_tooltip_name, 20, 8, 14)


func _on_focus_button_pressed():
	pressed_pill()
	use_button.grab_focus()
	
	




func _on_focus_button_focus_entered():
	_on_pill_image_mouse_entered()
	
	var par = get_parent()
	var ind = get_index()
	
	if par.get_child(ind + 1) != null:
		focus_button.focus_neighbor_right = par.get_child(ind + 1).focus_button.get_path()
	else:
		focus_button.focus_neighbor_right = NodePath("")
		
	if ind != 0:
		focus_button.focus_neighbor_left = par.get_child(ind - 1).focus_button.get_path()
	else:
		focus_button.focus_neighbor_left = NodePath("")
		

func _on_focus_button_focus_exited():
	_on_pill_image_mouse_exited()
	
#	if use_button.has_focus() == false and sell_button.has_focus() == false:
#		interact_button.visible = false
		
@onready var focus_button = $FocusButton

@onready var controller_pill_hotkey = $ControllerPillHotkey


func _on_interact_button_visibility_changed():
	pass
	
