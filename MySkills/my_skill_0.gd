extends Button


class_name MySkillButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main:
	set(value):
		mainscreen = value
		myparent = get_parent()


var myindex
var mydictkey
var id
@onready var stack_display = $StackDisplay

var stack = 0:
	set(value):
		stack = value
		if stack != 0:
			stack_display.visible = true
			stack_display.text = "[right]" + str(stack)
		else:
			stack_display.visible = false

@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine

@onready var animation_player = $AnimationPlayer

@onready var tooltip_name = $SkillTooltip/TooltipName
@onready var tooltip_cost = $SkillTooltip/TooltipCost
@onready var tooltip_desc = $SkillTooltip/TooltipDesc
@onready var desc_tooltip_frame = $SkillTooltip/TooltipTitleHolder/DescTooltipFrame


func setup_button():
	if myindex != null:
		skill_thumbnail.texture = ItemDic.norm_items[str(myindex)]["thumbnail"]
		cooldown_progress_bar.max_value = ItemDic.norm_items[str(myindex)]["cooldown_s"]
		cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
		id = ItemDic.norm_items[str(myindex)]["id"]
		

func _on_pressed_gen_chart():
	if myindex != null and cooldown_progress_bar.visible == false:
		
		var c = Callable(ItemDic, "active_item_" + str(myindex))
		c.call(mainscreen, self)
		
		
	else:
		no_skill_sfx.play()

@onready var cooldown_progress_bar = $CooldownProgressBar

func _on_cool_timer_timeout():
	if cooldown_progress_bar.value > 0:
		cooldown_progress_bar.value -= 0.1
	else:
		cooldown_progress_bar.value = cooldown_progress_bar.max_value

@onready var cooldown_display = $CooldownProgressBar/CooldownDisplay
@onready var trigger_time_display = $SkillShine/TriggerTimeDisplay

@onready var use_button = $InteractButton/UseButton
@onready var info_button = $InteractButton/InfoButton


var remaining_trigger_time : int

func update_cooldown():
	if myindex != null:
		
					
		if cooldown_progress_bar.value > 1:
			cooldown_progress_bar.value -= 1
			cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
			
		else:
			cooldown_progress_bar.visible = false	
			
		
		if remaining_trigger_time > 0:
			
			skill_shine.visible = true
			remaining_trigger_time -= 1
			
			trigger_time_display.text = "[center]" + str(remaining_trigger_time)
			
#			var c = Callable(ItemDic, "active_item_" + str(myindex))
#			c.call(mainscreen, self)
			
			if remaining_trigger_time == 0:
				skill_shine.visible = false
				cooldown_progress_bar.value = cooldown_progress_bar.max_value
				cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
				cooldown_progress_bar.visible = true

		
		if cooldown_progress_bar.visible == true:
			use_button.disabled = true
		else:
			use_button.disabled = false


@onready var skill_tooltip = $SkillTooltip

func _on_mouse_entered():
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		#skill_tooltip.visible = true
		
		grey_block.visible = false
		
		mouse_inside = true
		
		if myindex != null:
			skill_tooltip.visible = true
			tooltip_name.text = "[b]" + str(ItemDic.norm_items[str(myindex)]["name"])
			
			var direction : String = "↗"
			
			if ItemDic.norm_items[str(myindex)]["cost_dir"] == 1:
				direction = "🠉"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == -1:
				direction = "🠋"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == 0:
				direction = "🠊"
			elif ItemDic.norm_items[str(myindex)]["cost_dir"] == 999:
				direction = "🠊?"
			
			var modify : String = "(0%)"
			
			if ItemDic.norm_items[str(myindex)]["modify"] >= 0:
				modify = "[color=green](+" + str(ItemDic.norm_items[str(myindex)]["modify"]) + "%)"
			else:
				modify = "[color=red](" + str(ItemDic.norm_items[str(myindex)]["modify"]) + "%)"
				
			if ItemDic.norm_items[str(myindex)]["cost"] > 1:
				tooltip_cost.text = str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICKS x "  + str(modify)
			else:
				tooltip_cost.text = str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICK x " + str(modify)
			
			
			var c = Callable(ItemDic, "setup_desc_" + str(myindex))
			tooltip_desc.text = c.call(mainscreen, self)
			
			desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 18
			skill_tooltip.size.y = desc_tooltip_frame.size.y + 105
			skill_tooltip.global_position.y = self.global_position.y - (skill_tooltip.size.y + 20)
			#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
			

func _on_mouse_exited():
	if is_dragging == false:
		if interact_button.visible == false:
			var tween = self.create_tween()
			tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
			
			self.z_index = 0
			
			skill_tooltip.visible = false
			
			grey_block.visible = true
		
		mouse_inside = false

var mouse_inside = false


@onready var popup = $Popup
@onready var grey_block = $GreyBlock

@onready var interact_button = $InteractButton
@onready var drag_check_timer = $DragCheckTimer


func _input(event):
	if myindex != null:

#		if event.is_action_pressed("right_click") and mouse_inside == true:
#			var x = load("res://EndReports/item_info_popup.tscn")
#			var desc = x.instantiate()
#
#
#			desc.is_shop_popup = false
#
#			mainscreen.inven_info_holder.add_child(desc)
#
#
#			desc.mainscreen = self.mainscreen
#			desc.item_index = myindex
#
#			desc.connected_button = self
#
#			if is_dragging == false:
		if Input.is_action_just_pressed("left_click") and mouse_inside == true:
			if self.disabled == false:
				is_pressed = true
				drag_check_timer.start(0.3)
		
		if event.is_action_released("left_click"):
			is_pressed = false
				#interact_button.visible = true
			if is_dragging == true:
				var numb = -1
				var reorder = 0
				
				for x in myparent.get_child_count():
					numb += 1
					
					var sib = myparent.get_child(numb)
					
					if get_global_mouse_position().x > sib.global_position.x + 40:
						reorder = sib.get_index() + 1
					
					
					
				self.reparent(myparent)
				myparent.move_child(self, reorder)
				is_dragging = false
				set_physics_process(false)
				drag_check_timer.stop()
				dummy.queue_free()
				dummy = null
				_on_mouse_exited()
				
			if mouse_inside == true:
				pass
				
				
			elif self.scale > Vector2(1,1):
				
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
				
				self.z_index = 0
				
				grey_block.visible = true
				interact_button.visible = false
			

			
			
func _physics_process(delta):
	if is_dragging == true:
		self.global_position.x = lerp(self.global_position.x, get_global_mouse_position().x - 40, 0.6)
		self.global_position.y = lerp(self.global_position.y, get_global_mouse_position().y - 40, 0.6)
		#rotation = self.global_position.angle_to_point(get_global_mouse_position())
		lerp_angle(rotation, self.global_position.angle_to_point(get_global_mouse_position()), 10)
		
		if running_dummy == false:
			var numb = -1
			var reorder = 0
			
			for x in myparent.get_child_count():
				numb += 1
				
				var sib = myparent.get_child(numb)
				
				if get_global_mouse_position().x > sib.global_position.x + 40:
					reorder = sib.get_index() + 1
			
			if reorder != prev_target_order:
				move_dummy(reorder)
				prev_target_order = reorder

var running_dummy = false
var prev_target_order : int

func move_dummy(target_order : int):
	if dummy != null:
		#running_dummy = true

		
		myparent.move_child(dummy, target_order)
#		var sizetween = self.create_tween()
#		sizetween.tween_property(dummy, "custom_minimum_size:x", 0, 0.1)
#		await get_tree().create_timer(0.1).timeout

		

		var sizetween2 = self.create_tween()
		sizetween2.tween_property(dummy, "custom_minimum_size:x", 80, 0.1)
		await get_tree().create_timer(0.1).timeout
		running_dummy = false
		
var is_dragging = false
var myparent

func _on_use_button_pressed():
	print("PRESSED")
	if myindex != null:
		if is_queued == false:
			mainscreen.add_queued_skill(self)
		else:
			mainscreen.remove_queued_skill(self)
		
		_on_mouse_exited()
#	skill_tooltip.visible = false
#	interact_button.visible = false
#	_on_mouse_exited()
#
#	_on_pressed()
#
#	interact_button.visible = false
#	var tween = self.create_tween()
#	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
#
#	self.z_index = 0
#
#	grey_block.visible = true
#


func _on_info_button_pressed():
	var x = load("res://EndReports/item_info_popup.tscn")
	var desc = x.instantiate()
	
	
	desc.is_shop_popup = false
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()
	
	mainscreen.inven_info_holder.add_child(desc)
	
	
	desc.mainscreen = self.mainscreen
	desc.item_index = myindex

	desc.connected_button = self
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true

var is_pressed = false

var dummy : TextureRect

func _on_drag_check_timer_timeout():
	if is_pressed == true:
		is_dragging = true
		
		dummy = mainscreen.dummy_texture.duplicate()
		self.add_sibling(dummy)
		get_parent().move_child(dummy, self.get_index())
		
		
		self.reparent(mainscreen.my_skills)
		print("DRAGGING")
		set_physics_process(true)
		


var is_queued = false:
	set(value):
		is_queued = value
		has_repeated = false



func write_log():
	if remaining_repeat_count == 0:
		mainscreen.format_new_log("PLAYING COMMAND: " + str(ItemDic.norm_items[str(myindex)]["name"]))




#FLAGS

var remaining_repeat_count = 0:
	set(value):
		if remaining_repeat_count == 0 and value != 0:
			
			if value == 1:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2", true)
			if value == 2:
				mainscreen.format_new_log("THREE IN A ROW! RETRIGGERING * 3", true)
			if value == 3:
				mainscreen.format_new_log("FOUR IN A ROW! RETRIGGERING * 4", true)
			if value == 4:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2", true)
			if value == 5:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2", true)
			if value == 6:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2")
			if value == 7:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2")
			if value == 8:
				mainscreen.format_new_log("TWO IN A ROW! RETRIGGERING * 2")
				
		remaining_repeat_count = value
		
var has_repeated = false


var skill_triggered = false
