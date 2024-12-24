extends Button


class_name MySkillButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main


var myindex
var stack = 1

@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine
@onready var animation_player = $AnimationPlayer


func setup_button():
	if myindex != null:
		skill_thumbnail.texture = ItemDic.norm_items[str(myindex)]["thumbnail"]
		cooldown_progress_bar.max_value = ItemDic.norm_items[str(myindex)]["cooldown_s"]
		cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
		
		#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]

func _on_pressed():
	if myindex != null and cooldown_progress_bar.visible == false:
		
		
		
		if ItemDic.norm_items[str(myindex)]["is_trigger"] == false:
			
			cooldown_progress_bar.value = cooldown_progress_bar.max_value
			cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
			cooldown_progress_bar.visible = true
		
		elif remaining_trigger_time == 0:
			remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
			skill_shine.visible = true
			
		else:
			remaining_trigger_time = 0
			skill_shine.visible = false
			cooldown_progress_bar.value = cooldown_progress_bar.max_value
			cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
			cooldown_progress_bar.visible = true
			
			
		var c = Callable(ItemDic, "active_item_" + str(myindex))
		c.call(mainscreen, self)
		
		trigger_time_display.text = "[center]" + str(remaining_trigger_time)
				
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
			
			var c = Callable(ItemDic, "active_item_" + str(myindex))
			c.call(mainscreen, self)
			
			if remaining_trigger_time == 0:
				skill_shine.visible = false
				cooldown_progress_bar.value = cooldown_progress_bar.max_value
				cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
				cooldown_progress_bar.visible = true

		
		if cooldown_progress_bar.visible == true:
			use_button.disabled = true
		else:
			use_button.disabled = false
			
func _on_mouse_entered():
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		grey_block.visible = false
		
		mouse_inside = true

func _on_mouse_exited():
	if interact_button.visible == false:
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
		
		grey_block.visible = true
	
	mouse_inside = false

var mouse_inside = false


@onready var popup = $Popup
@onready var grey_block = $GreyBlock

@onready var interact_button = $InteractButton


func _input(event):
	if myindex != null:
		if event.is_action_pressed("right_click") and mouse_inside == true:
			var x = load("res://EndReports/item_info_popup.tscn")
			var desc = x.instantiate()
			
			
			desc.is_shop_popup = false
			
			mainscreen.inven_info_holder.add_child(desc)
			
			
			desc.mainscreen = self.mainscreen
			desc.item_index = myindex

			desc.connected_button = self
			
		
		if event.is_action_released("left_click"):
			if mouse_inside == true:
				interact_button.visible = true
				
				
				
			elif self.scale > Vector2(1,1):
				
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
				
				self.z_index = 0
				
				grey_block.visible = true
				interact_button.visible = false




func _on_use_button_pressed():
	_on_pressed()
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true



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


func _on_skill_shine_visibility_changed():
	if skill_shine.visible == true:
		use_button.text = "DEACTIVATE"
	else:
		use_button.text = "ACTIVATE"
