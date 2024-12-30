extends Button


class_name MySkillButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main


var myindex
var mydictkey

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
		
		

func _on_pressed():
	if myindex != null and cooldown_progress_bar.visible == false:
		
		mainscreen.disable_all_skill()
		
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
			
			var modify : String = "(0%)"
			
			if ItemDic.norm_items[str(myindex)]["modify"] >= 0:
				modify = "[color=green](+" + str(ItemDic.norm_items[str(myindex)]["modify"]) + "%)"
			else:
				modify = "[color=red](" + str(ItemDic.norm_items[str(myindex)]["modify"]) + "%)"
				
			if ItemDic.norm_items[str(myindex)]["cost"] > 1:
				tooltip_cost.text = "[right]" + str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICKS x "  + str(modify)
			else:
				tooltip_cost.text = "[right]" + str(ItemDic.norm_items[str(myindex)]["cost"]) + " TICK x " + str(modify)
			
			var c = Callable(ItemDic, "setup_desc_" + str(myindex))
			tooltip_desc.text = c.call(mainscreen, self)
			
			desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
			skill_tooltip.size.y = desc_tooltip_frame.size.y + 105
			skill_tooltip.global_position.y = self.global_position.y - (skill_tooltip.size.y + 20)
			#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
			

func _on_mouse_exited():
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
				#interact_button.visible = true
				pass
				
				
			elif self.scale > Vector2(1,1):
				
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
				
				self.z_index = 0
				
				grey_block.visible = true
				interact_button.visible = false




func _on_use_button_pressed():
	skill_tooltip.visible = false
	interact_button.visible = false
	_on_mouse_exited()
	
	#_on_pressed()
	if self.get_parent() == mainscreen.active_my_skills:
		self.reparent(mainscreen.to_play_hbox)
	else:
		self.reparent(mainscreen.active_my_skills)
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true

func trigger():
	var c = Callable(ItemDic, "active_item_" + str(myindex))
	c.call(mainscreen, self)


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



