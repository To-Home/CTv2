extends Button


class_name MyPassiveButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main
var stack = 1
var sellprice

var base_trait_needed_day = 3
var trait_needed_day = base_trait_needed_day:
	set(value):
		trait_needed_day = value
		if mainscreen.saveload_finished == true:
			if trait_needed_day < 1 and trait_type == "NONE":
				trait_type = trait_dic.keys().pick_random()
				
				if trait_type == "STABLE":
					mainscreen.base_share_stack += 30
				elif trait_type == "RISK-TAKER":
					mainscreen.base_lev_stack *= 2
				elif trait_type == "LOYAL":
					mainscreen.passive_slot += 1
				elif trait_type == "ECONOMIC":
					mainscreen.base_token_reward += 3
				elif trait_type == "OBSESSIVE":
					pass
				skill_shine.visible = true

		elif trait_type != "NONE":
			skill_shine.visible = true
			
			
@onready var traitsfx = $traitsfx
		
var trait_type = "NONE":
	set(value):
		trait_type = value
		if mainscreen.saveload_finished == false:
			if trait_needed_day < 1 and trait_type == "NONE":
				if trait_type == "STABLE":
					mainscreen.base_share_stack += 30
				elif trait_type == "RISK-TAKER":
					mainscreen.base_lev_stack *= 2
				elif trait_type == "LOYAL":
					mainscreen.passive_slot += 1
				elif trait_type == "ECONOMIC":
					mainscreen.base_token_reward += 3
				elif trait_type == "OBSESSIVE":
					pass
				skill_shine.visible = true

var trait_dic = { 
"STABLE" : "+30 BASE SHARES", 
"RISK-TAKER" : "2X BASE LEVERAGE RATIO",
"LOYAL" : "+1 ADVISOR SLOT",
"ECONOMIC" : "+3 REWARD GOLD",
"OBSESSIVE" : "ALWAYS TRIGGER TWICE"}

# NONE
# STABLE +30 SHARES
# RISK-TAKER 2X LEV
# MANIPULATOR +10% PRICE
# LOYAL +1 SLOT
# ECONOMIC +3 GOLD
# OBSESSIVE ALWAYS TRIGGER TWICE

var myindex :
	set(value):
		if value != null:
			myindex = int(value)
		else:
			myindex = value	
func connect_signal():
	print(str(myindex) + "myindex")
	var c = Callable(PassiveDic, "signal_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

func disconnect_signal():
	print(str(myindex) + "myindex")
	var c = Callable(PassiveDic, "disconnect_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

var queued_trigger = false

func trait_progress():
	trait_needed_day -= 1
	if trait_needed_day == 0:
		animation_player.play("bounce")
		traitsfx.play()
		
func passive_func():
	var c = Callable(PassiveDic, "passive_item_" + str(myindex))
	c.call(mainscreen, self)
func passive_func2():
	var c = Callable(PassiveDic, "passive_item2_" + str(myindex))
	c.call(mainscreen, self)
func passive_func3():
	var c = Callable(PassiveDic, "passive_item3_" + str(myindex))
	c.call(mainscreen, self)
	
	#trait_needed_day -= 1

func passive_queue_sell():

		mainscreen.trigger_next_passive(self)
		if trait_type == "OBSESSIVE":
			mainscreen.trigger_next_passive(self)

func passive_queue_sell_2():
		print("xxxxxxxxxxxxx 2")
		mainscreen.trigger_next_passive(self, 2)
		if trait_type == "OBSESSIVE":
			mainscreen.trigger_next_passive(self, 2)

func passive_queue_sell_3():

		mainscreen.trigger_next_passive(self, 3)
		if trait_type == "OBSESSIVE":
			mainscreen.trigger_next_passive(self, 3)
			
@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine
@onready var animation_player = $AnimationPlayer


func setup_button():
	if myindex != null:
		skill_thumbnail.texture = PassiveDic.norm_items[str(myindex)]["thumbnail"]
		#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
		
		if sellprice == null:
			sellprice = PassiveDic.norm_items[str(myindex)]["sellprice"]
		

@onready var passive_tooltip = $PassiveTooltip
@onready var tooltip_name = $PassiveTooltip/TooltipName
@onready var tooltip_desc = $PassiveTooltip/TooltipDesc
@onready var desc_tooltip_frame = $PassiveTooltip/TooltipTitleHolder/DescTooltipFrame
@onready var tooltip_trait = $PassiveTooltip/TooltipTrait

func _on_mouse_entered():
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		#skill_tooltip.visible = true
		
		grey_block.visible = false
		
		mouse_inside = true
		
		if myindex != null:
			passive_tooltip.visible = true
			tooltip_name.text = "[b]" + str(PassiveDic.norm_items[str(myindex)]["name"])
			

			var traittext 
			if trait_type != "NONE":
				traittext = mainscreen.format_text(trait_dic[trait_type])
			else:
				traittext = "EARNED IN " + str(trait_needed_day) + " DAY(S)"
				
			tooltip_trait.text = "[color=darkgoldenrod]" + trait_type + "[/color]\n" + traittext
			
			var c = Callable(PassiveDic, "setup_desc_" + str(myindex))
			tooltip_desc.text = c.call(mainscreen, self)
			
			desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 20
			passive_tooltip.size.y = desc_tooltip_frame.size.y + 112
			passive_tooltip.global_position.y = self.global_position.y - (passive_tooltip.size.y + 20)



func _on_mouse_exited():
	if interact_button.visible == false:
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
		
		passive_tooltip.visible = false
		
		grey_block.visible = true
	
	mouse_inside = false

var mouse_inside = false


@onready var popup = $Popup
@onready var grey_block = $GreyBlock
@onready var interact_button = $InteractButton
@onready var info_button = $InteractButton/InfoButton

func _input(event):
	if myindex != null:
#		if (event.is_action_pressed("right_click") or event.is_action_pressed("left_click")) and mouse_inside == true:
#			var x = load("res://EndReports/passive_info_popup.tscn")
#			var desc = x.instantiate()
#
#			desc.is_shop_popup = false
#
#			mainscreen.inven_info_holder.add_child(desc)
#
#
#			desc.mainscreen = self.mainscreen
#			desc.connected_button = self
#			desc.item_index = myindex

			
		if event.is_action_released("left_click"):
			if mouse_inside == true:
				interact_button.visible = true
				passive_tooltip.visible = false
				
			elif self.scale > Vector2(1,1):
				
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
				
				self.z_index = 0
				
				grey_block.visible = true
				interact_button.visible = false
	



func _on_info_button_pressed():
	var x = load("res://EndReports/passive_info_popup.tscn")
	var desc = x.instantiate()
	
	desc.is_shop_popup = false
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()
	
	mainscreen.inven_info_holder.add_child(desc)
	
	mainscreen.inven_info_holder.add_child(desc)
	
	
	desc.mainscreen = self.mainscreen
	desc.connected_button = self
	desc.item_index = myindex
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true


func _on_sell_button_pressed():
	mainscreen.tokens += sellprice * mainscreen.sell_price_mult
	animation_player.process_mode = 0
	stack = 1
	if myindex != null:
		mainscreen.remove_passive(self)
		skill_shine.visible = false
	if trait_type == "STABLE":
		mainscreen.base_share_stack -= 30
		trait_type = "NONE"
		trait_needed_day = base_trait_needed_day
	elif trait_type == "RISK-TAKER":
		mainscreen.base_lev_stack /= 2
		trait_type = "NONE"
		trait_needed_day = base_trait_needed_day
	elif trait_type == "LOYAL":
		visible = false
		mainscreen.passive_slot -= 1
		queue_free()
		var seperation = 4
		mainscreen.passive_my_skills.size.x = 0
		
		while mainscreen.passive_my_skills.size.x < 390:
			print("updating seperation too small")
			mainscreen.passive_my_skills.add_theme_constant_override("separation", seperation)
			seperation += 1
			
			while mainscreen.passive_my_skills.size.x > 401:
				print("updating seperation")
				mainscreen.passive_my_skills.add_theme_constant_override("separation", seperation)
				seperation -= 1
				mainscreen.passive_my_skills.size.x = 400
				
	elif trait_type == "ECONOMIC":
		mainscreen.base_token_reward -= 3
		trait_type = "NONE"
		trait_needed_day = base_trait_needed_day
	elif trait_type == "OBSESSIVE":
		trait_type = "NONE"
		trait_needed_day = base_trait_needed_day
	
	
