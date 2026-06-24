extends Button


class_name MySkillButton

@onready var skill_thumbnail = $SkillThumbnail
@onready var broken_thumb = $BrokenThumb


var mainscreen : main:
	set(value):
		mainscreen = value
		
		myparent = get_parent()
		
		if mainscreen.is_controller == true:
			mainscreen.recursive_update_button_focus(self, 2)
		
		
@onready var tag_icons = $TagIcons


@export var view_only = false
@export var shop_mode = false
@export var target_select_mode = false

#itemdic id
var myindex:
	set(value):
		myindex = value
		
		
		if myindex == null:
			self.focus_mode = 0
			
		elif mainscreen != null:
			if mainscreen.is_controller == true:
				self.focus_mode = 2
		
		

#full deck entry id
var mydictkey
#	set(value):
#		mydictkey = value
#
#		if myindex != null and mainscreen != null and mydictkey != null:
#			mainscreen.full_deck.erase(str(mydictkey))
#
#			mainscreen.full_deck[str(mydictkey)] = {
#				"index": myindex,
#				"stack": stack,
#				"tags": tags,
#				"level": level
#			}

#card brand id
var id : Array

#brand
var brand : Array

#price change modis
var price_modifier_mult : float = 1
var price_modifier_add : float = 0
var price_modifier_temp : float = 0

var maxtags = 3


var mycolor: String = "NULL"

var draw_day : int = 0
var last_trigger_day = 0

#HOW MANY TIMES THIS CARD HAS BEEN TRIGGERED TODAY
var has_triggered_for = 0:
	set(value):
		has_triggered_for = value
		
		if has_triggered_for >=3 and has_triggered_for%3 == 0:
			mainscreen.retriggered_3_times.emit()
		
		if has_triggered_for >=5 and has_triggered_for%5 == 0:
			mainscreen.retriggered_5_times.emit()
			print("@@EMITTED RETRIGGER5")

var effect_already_triggered = false

#THIS WILL MAKE THE CARD IRREMOVABLE , UNTRANSFORMABLE
var is_eternal = false

#IF THIS CARD WILL BE REMOVED WHEN BEING USED
@onready var deleted_audio = $DeletedAudio

var remove_queued = false:
	set(value):
		broken_thumb.modulate = Color(1, 1, 1, 1)
		
		if value == false:
			remove_queued = value
		elif is_eternal == false:
			remove_queued = value
			
		if remove_queued == true or long_deactivate == true:
			
			if remove_queued == true and long_deactivate == true:
				broken_thumb.visible = true
				self.modulate = Color(0.5, 0.5, 0.5, 1)
				
				if ItemDic.has_method("on_delete_" + str(myindex)) == true:
					var c = Callable(ItemDic, "on_delete_" + str(myindex))
					c.call(mainscreen, self)
					
			elif remove_queued == false:
				broken_thumb.visible = false
				self.modulate = Color(0.5, 0.5, 0.5, 1)
			else:
				broken_thumb.visible = true
				self.modulate = Color(0.5, 0.5, 0.5, 1)
				
				if is_locked == true:
					lock_thumb.texture = load("res://Graphics/UI/remakeskillicons/broken_lock.png")
				
				if ItemDic.has_method("on_delete_" + str(myindex)) == true:
					var c = Callable(ItemDic, "on_delete_" + str(myindex))
					c.call(mainscreen, self)
		else:
			self.modulate = Color(1, 1, 1, 1)
			broken_thumb.visible = false
			
#DEACTIVATES CARD WITHOUT REMOVING IT, NO VISUAL CHANGES
#INTERNAL CODE PURPOSE WHEN REMOVE QUEUED CANNOT BE PLACED
var deactivate = false

#DEACTIVATES CARD WITHOUT REMOVING IT, WITH VISUAL CHANGES
#WILL NOT RESET AUTOMATICALLY, NEED EXTERNAL CODE TO CHANGE.
var long_deactivate = false:
	set(value):
		
		if value == false:
			long_deactivate = value
		elif is_eternal == false:
			long_deactivate = value

		if remove_queued == true or long_deactivate == true:
			
			if remove_queued == true and long_deactivate == true:
				broken_thumb.visible = true
				self.modulate = Color(0.5, 0.5, 0.5, 1)
			elif remove_queued == false:
				broken_thumb.visible = false
				self.modulate = Color(0.5, 0.5, 0.5, 1)
			else:
				broken_thumb.visible = true
				self.modulate = Color(0.5, 0.5, 0.5, 1)
		else:
			self.modulate = Color(1, 1, 1, 1)
			broken_thumb.visible = false
			





#IMMOVABLE STOPS CARDS FROM MOVING, DISCARDING
#(IS NOT SETUP YET)
var immovable = false

#tags stored in card
var tags : Dictionary:
	set(value):
		tags = value
		
		if myindex != null and mainscreen != null and mydictkey != null:
			mainscreen.full_deck.erase(str(mydictkey))
			
			mainscreen.full_deck[str(mydictkey)] = {
				"index": myindex,
				"stack": stack,
				"tags": tags,
				"level": level
			}
			

#		for x in tag_icons.get_children():
#			tag_icons.remove_child(x)
#			x.queue_free()
#
#		var numb = 0
#
#		for x in tags.size():
#
#			var index = tags.keys()[numb]
#			var new : TextureRect = tag_icon_0.duplicate()
#			tag_icons.add_child(new)
#			new.texture = UpgradeDic.norm_ups[str(index)]["thumbnail"]
#			new.visible = true
#			numb += 1


@onready var stack_display = $StackDisplay
@onready var level_display = $LevelDisplay

#LEVEL = ADDITIONAL RETRIGGER COUNT
var level : int:
	set(value):
		level = value
		level_display.text = "+"
		
		if level != 0 or temp_level != 0:
			level_display.text = "+"
			level_display.visible = true
#			if level < 5:
#				level_display.text = "[right]+"
#			elif level <10:
#				level_display.text = "[right]++"
#			else:
#				level_display.text = "[right]+++"
		else:
			level_display.visible = false
			
			
		if myindex != null and mainscreen != null and mydictkey != null and remove_queued == false:
			mainscreen.full_deck.erase(str(mydictkey))
			
			mainscreen.full_deck[str(mydictkey)] = {
				"index": myindex,
				"stack": stack,
				"tags": tags,
				"level": level
			}


var temp_level : int:
	set(value):
		temp_level = value
		level_display.text = "+"
		
		if level != 0 or temp_level != 0:
			level_display.text = "+"
			level_display.visible = true
#			if level < 5:
#				level_display.text = "[right]+"
#			elif level <10:
#				level_display.text = "[right]++"
#			else:
#				level_display.text = "[right]+++"
		else:
			level_display.visible = false

var stack : float = 0:
	set(value):
		stack = value
		if stack != 0:
			stack_display.visible = true
			stack_display.text = "[left]" + str(stack)
		else:
			stack_display.visible = false
		
		
		if myindex != null and mainscreen != null and mydictkey != null:
			mainscreen.full_deck.erase(str(mydictkey))
			
			mainscreen.full_deck[str(mydictkey)] = {
				"index": myindex,
				"stack": stack,
				"tags": tags,
				"level": level
			}

#FOR KEEPING SINGLE-USE VARIABLES
var temp_stack : float = 0
		
@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine

@onready var animation_player = $AnimationPlayer

@onready var tooltip_name = $SkillTooltip/TooltipName
@onready var tooltip_cost = $SkillTooltip/TooltipCost
@onready var tooltip_desc = $SkillTooltip/TooltipDesc
@onready var desc_tooltip_frame = $SkillTooltip/TooltipTitleHolder/DescTooltipFrame

@onready var tag_icon_0 = $TagIcon0

#TAGS REPEAT FLAG
var tag2_done = false

var tag101_done = false

var tag105_done = false
var tag106_done = false
var tag109_done = false

var already_drawn = false

func setup_button(internal = false, only_visuals = false):
	if myindex != null:
		if internal == false:
			skill_thumbnail.texture = ItemDic.norm_items[str(myindex)]["thumbnail"]
		
		ItemDic.set_skill_color(mainscreen, self)
		
		cooldown_progress_bar.max_value = ItemDic.norm_items[str(myindex)]["cooldown_s"]
		cooldown_display.text = "[center]" + str(cooldown_progress_bar.value)
		id.clear()
		id = ItemDic.norm_items[str(myindex)]["id"].duplicate()
		brand.clear()
		brand = ItemDic.norm_items[str(myindex)]["brand"].duplicate()
		print("///INDEX IS ", myindex)
		print("///LOADED BRAND IS ", ItemDic.norm_items[str(myindex)]["brand"])
		print("///BRAND IS", brand)
		
		#price_modifier_add = mainscreen.card_modif_add
		price_modifier_mult = mainscreen.card_modif_mult
		
		print("%%%%%", mainscreen.card_modif_mult)
		
		print("%%%%%", price_modifier_mult)
		
		maxtags = mainscreen.upgrade_per_card
		
		
		
		
#		if id.has(0):
#			maxtags += mainscreen.upgrade_bonus_0
#		if id.has(1):
#			maxtags += mainscreen.upgrade_bonus_1
#		if id.has(2):
#			maxtags += mainscreen.upgrade_bonus_2
#		if id.has(3):
#			maxtags += mainscreen.upgrade_bonus_3
#		if id.has(0):
#			maxtags += mainscreen.upgrade_bonus_4
#		if id == 5:
#			maxtags += mainscreen.upgrade_bonus_5
#		if id == 6:
#			maxtags += mainscreen.upgrade_bonus_6
#		if id == 7:
#			maxtags += mainscreen.upgrade_bonus_7
#		if id == 8:
#			maxtags += mainscreen.upgrade_bonus_8
#		if id == 9:
#			maxtags += mainscreen.upgrade_bonus_9
#		if id == 10:
#			maxtags += mainscreen.upgrade_bonus_10
#
			
		#################################
		#### EXTRA MODIFIERS BY TAGS ####
		#################################
		
		
		
		##"2" = REPEAT
		if tags.has("2") == true:
			starting_repeat_count += tags["2"]
		
		#"6" = MADNESS
		if tags.keys().has("6") == true:
			price_modifier_mult *= 10 * tags["6"]
		
		#"100" = VOLATILE
		if tags.keys().has("100") == true:
			price_modifier_mult *= 1.5 * tags["100"]
		
		#"102" = VOLATILE
		if tags.keys().has("102") == true:
			price_modifier_mult *= 10 * tags["102"]
#
#		#"103" = BANDWAGON
#		if tags.keys().has("103") == true:
#			if id <= 3:
#				price_modifier_mult *= 2 * tags["103"]
#
		#"107" = BIAS
		if tags.keys().has("107") == true:
			var n = 0
			var repeat_stack = 0
			for x in mainscreen.full_deck.size():
				var array = mainscreen.full_deck.keys()
				var target = array[n]
				var check_index = mainscreen.full_deck[target]["index"]
				
				if id == ItemDic.norm_items[str(check_index)]["id"]:
					repeat_stack += 1
				
				
				n += 1
			
			
			price_modifier_mult *= 1.1 * tags["107"] * repeat_stack
	
	
		
#		if only_visuals == false:
#			starting_repeat_count += level
#			remaining_repeat_count = starting_repeat_count
		
		
		
		if mainscreen.on_load == false and already_drawn == false and ItemDic.has_method("setup_on_draw_" + str(myindex)) == true:
			var c = Callable(ItemDic, "setup_on_draw_" + str(myindex))
			c.call(mainscreen, self)
			already_drawn = true
#		elif mainscreen.on_load == true:
#			already_drawn = true
		
func _on_pressed_gen_chart():
	if myindex != null and cooldown_progress_bar.visible == false:
		
		var index = mainscreen.current_queue_skill.get_index() + 1
		
#		if tags.has("101") and tag101_done == false:
#			if mainscreen.current_queue_skill.get_index() != 0:
#				if brand != mainscreen.queued_skills.get_child(index-2).brand:
#					mainscreen.current_queue_skill.price_modifier_mult *= 2.0 * tags["101"]
#					tag101_done = true
		
		#HONORED
		if tags.keys().has("104"):
			if mainscreen.current_queue_skill.get_index() != 0:
				if randi_range(1,100) < 10.0 * tags["104"]:
					mainscreen.tokens += 1
		
		#"105" = AFTERMARKET
		if tags.keys().has("105") and tag105_done == false:
			if mainscreen.remaining_discards == 0:
				remaining_repeat_count += tags["105"]
				tag105_done = true
		
		
		
		
		#CULT
		if tags.keys().has("108"):
			if randi_range(1,100) < 5 * tags["108"]:
				var newid = randi_range(1,10000)
				while mainscreen.full_deck.keys().has(str(newid)):
					newid = randi_range(1,10000)
					
				mainscreen.full_deck[str(newid)] = {
					"index": myindex,
					"stack": stack,
					"tags" : tags,
					"level" : level
				}
				
				mainscreen.current_remaining_deck[str(newid)] = {
					"index": myindex,
					"stack": stack,
					"tags" : tags,
					"level" : level
				}
		
		#"109" = EFFICIENCY
		if tags.keys().has("109") == true and tag109_done == false:
			if mainscreen.queued_skills.get_child_count() <= 3:
				tag109_done = true
				remaining_repeat_count += 1 * tags["109"]
		
		
		
		#"110" = ACE
		if tags.keys().has("110") == true:
			if mainscreen.queued_skills.get_child_count() <= 1:
				price_modifier_mult *= 10 * tags["110"]
			
			
					
					
	
		
		
			
		var c = Callable(ItemDic, "active_item_" + str(myindex))
		c.call(mainscreen, self)
		
		mainscreen.prev_played_cards += [myindex]
		
		
		#ADD COPY UPON 'MADNESS'
		if tags.keys().has("6"):
			var newid = randi_range(0,10000000)
			while mainscreen.full_deck.keys().has(str(newid)):
				newid = randi_range(0,10000000)
			
			var newindex
			if myindex < 110 and myindex > 100:
				newindex = 100
			elif myindex < 120 and myindex > 110:
				myindex = 110
				
			mainscreen.full_deck[str(newid)] = {
			"index": newindex,
			"stack": stack,
			"tags": tags,
			"level": level
			}
			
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
@onready var tooltip_up = $SkillTooltip/TooltipUp
@onready var up_tag_frame = $SkillTooltip/TooltipTitleHolder/UpTagFrame
@onready var upgrade_tooltip_frame = $SkillTooltip/TooltipTitleHolder/UpgradeTooltipFrame
@onready var tooltip_up_tag = $SkillTooltip/TooltipUpTag


@onready var skillmode_thumb = $skillmodeThumb
@onready var skillmode_thumb_outline = $skillmodeThumbOutline

@onready var modify_cost_tooltip = $ModifyCostTooltip
@onready var modify_type_text = $ModifyCostTooltip/ModifyTypeText
@onready var modify_cost_text = $ModifyCostTooltip/ModifyCostText

@onready var type_desc_1 = $SkillTooltip/Type/TypeDesc1

@onready var modify_tooltip_frame = $ModifyCostTooltip/ModifyTooltipFrame



var mouse_is_in = false

func _on_mouse_entered():
	#setup_text_size()
	mouse_is_in = true
	
	if mainscreen != null:
		if mainscreen.tutorial_enabled == true:
			if mainscreen.tuto_current_step == 8:
				mainscreen.tuto_next.visible = true
	
	
	if mainscreen != null:
		
		if self.disabled == false and view_only == false and shop_mode == false and target_select_mode == false:
			mainscreen.show_combos_visually()
				
		if myindex != null:# and (mainscreen.hand_mode_norm == true or view_only == true):
			
			if self.scale == Vector2(1,1):
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
			
			self.z_index = 1
			
			#skill_tooltip.visible = true
			
			grey_block.visible = false
			
			mouse_inside = true
			
			if myindex != null:
				
				if view_only == false:
					#applied_passives.visible = true
					setup_applied_perk_tooltip()
				
				
				if disabled == false and skill_tooltip_holder.get_child_count() == 0:
						
					skill_tooltip.visible = true
					tooltip_name.text = "[b]" + tr(str(ItemDic.norm_items[str(myindex)]["name"]))
					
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
					tooltip_desc.text = mainscreen.format_text(tooltip_desc.text)
					
					if temp_level != 0:
						tooltip_desc.text += "\n(MERGE BONUS: +" + str(temp_level) + " RETRIGGERS)"
						
					tooltip_desc.text = await mainscreen.wrap_text(tooltip_desc)
					
					var n = 0
					type_desc_1.text = ""
					for x in ItemDic.norm_items[str(myindex)]["brand"].size():
						if n == 0:
							type_desc_1.text += tr(ItemDic.norm_items[str(myindex)]["brand"][n])
						else:
							type_desc_1.text += ", " + tr(ItemDic.norm_items[str(myindex)]["brand"][n])
						
						n += 1
					
	#			if tags.size() > 0:
	#				tooltip_desc.text += "\n\n"
				
					var numb = 0
				
#				tooltip_up.text = "[color=grey]UPGRADES: " + str(tags.size()) + "/" + str(maxtags) + "[/color]\n"
#
#				for x in tags.size():
#					var index = tags.keys()[numb]
#					if tags[index] == 1:
#						tooltip_up.text += str(UpgradeDic.norm_ups[str(index)]["name"]) + "[/color]"
#
#
#					else:
#						tooltip_up.text += str(UpgradeDic.norm_ups[str(index)]["name"]) + "+" + str(tags[index]) + "[/color]"
#
#					#UPGRADE +INFO SETUP
#					tag_0_title.text = str(UpgradeDic.norm_ups[str(index)]["name"]) + "[/color]"
#					var a = Callable(UpgradeDic, "setup_desc_" + str(index))
#					tag_0_desc.text =  a.call(mainscreen, self, tags[index])
#
#					tag_0_title.text = mainscreen.format_text(tag_0_title.text)
#					tag_0_desc.text = mainscreen.format_text(tag_0_desc.text)
#					tag_0.custom_minimum_size.y = tag_0_desc.get_content_height() + 55
#
#					var new = tag_0.duplicate()
#					tag_desc_container.add_child(new)
#					new.visible = true
#
#
#					numb += 1
#
#					if numb != tags.size():
#						tooltip_up.text += ", "
				
				#THIS IS FOR DISPLAYING INDIVIDUAL TAG TOOLTIPS!!
				#TO BE ADDED
				#var level = tags[str(myindex)]
					
					tooltip_desc.text = mainscreen.format_text(tooltip_desc.text)
					tooltip_up.text = mainscreen.format_text(tooltip_up.text)
					type_desc_1.text = mainscreen.format_text(type_desc_1.text)
					
					desc_tooltip_frame.size.y = tooltip_desc.get_content_height() + 18
					upgrade_tooltip_frame.size.y = tooltip_up.get_content_height() + 18
					
	#			if tags.size() == 0:
	#				skill_tooltip.size.y = desc_tooltip_frame.size.y + 55
	#				skill_tooltip.global_position.y = self.global_position.y - (skill_tooltip.size.y + 20)
	#
	#				upgrade_tooltip_frame.visible = false
	#				up_tag_frame.visible = false
	#				tooltip_up.visible = false
	#				tooltip_up_tag.visible = false
	#
	#			else:
					
#				upgrade_tooltip_frame.visible = true
#				up_tag_frame.visible = true
#				tooltip_up.visible = true
#				tooltip_up_tag.visible = true
#
					skill_tooltip.size.y = desc_tooltip_frame.size.y + 104
					
	#				if view_only == false:
	#					skill_tooltip.global_position.y = self.global_position.y - (skill_tooltip.size.y + 20)
	#				else:
					skill_tooltip.global_position.x = self.global_position.x# + 90
					skill_tooltip.global_position.y = self.global_position.y - (desc_tooltip_frame.size.y) - 32
					skill_tooltip.global_position.y = self.global_position.y - skill_tooltip.size.y - (8 * skill_tooltip.scale.y)
					
					if view_only == true:
						skill_tooltip.global_position.x = self.global_position.x + 90
						skill_tooltip.global_position.y = self.global_position.y
					
					tag_desc_container.position = Vector2(308, -802)
					tag_desc_container.position.y -= 198 - (skill_tooltip.size.y * skill_tooltip.scale.y)
					
	#				if view_only == true:
					tag_desc_container.alignment = 0
					tag_desc_container.position = Vector2(308, 0)
					
#				elif tag_desc_container.global_position.x > mainscreen.main_camera.global_position.x:
#					tag_desc_container.position.x = -271
#
	#			if tag_desc_container.get_child_count() > 0:
	#				var check = tag_desc_container.get_child(tag_desc_container.get_child_count()-1)
	#				while check.global_position.y < mainscreen.main_camera.global_position.y - 360:
	#					tag_desc_container.global_position.y += 1
	#
				
				#tag_desc_container.global_position.y = upgrade_tooltip_frame.size.y + desc_tooltip_frame.size.y + 67 - 1000
				#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
				
				
				
			if mainscreen.hand_mode_move == true:
				
				skillmode_thumb.texture = load("res://Graphics/UI/skills/move.png")
				skillmode_thumb.visible = true
				skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/moveframe.gif")
				skillmode_thumb_outline.visible = true
				
				#modify_cost_tooltip.visible = true
				modify_type_text.text = tr("MOVE")
				
				if mainscreen.hand_modify_cost <= 1:
					modify_cost_text.text = str(mainscreen.hand_modify_cost) + tr(" TOKEN")
				else:
					modify_cost_text.text = str(mainscreen.hand_modify_cost) + tr(" TOKENS")
				
				modify_cost_tooltip.global_position.x = skill_tooltip.global_position.x
				#skill_tooltip.position.y -= (modify_tooltip_frame.size.y + (5* skill_tooltip.scale.y)) * skill_tooltip.scale.y
			
			elif mainscreen.hand_mode_merge == true:
				
				if mainscreen.portrait_id == 6:
					skillmode_thumb.texture = load("res://Graphics/UI/skills/merge.png")
					skillmode_thumb.visible = true
					skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/mergeframe.gif")
					skillmode_thumb_outline.visible = true
					
					#modify_cost_tooltip.visible = true
					modify_type_text.text = tr("MERGE")
					
					if mainscreen.hand_modify_cost <= 1:
						modify_cost_text.text = str(mainscreen.hand_modify_cost*10) + tr(" TOKEN")
					else:
						modify_cost_text.text = str(mainscreen.hand_modify_cost*10) + tr(" TOKENS")
					
					modify_cost_tooltip.global_position.x = skill_tooltip.global_position.x
					
				elif mainscreen.portrait_id == 8:
					skillmode_thumb.texture = load("res://Graphics/UI/skills/rot.png")
					skillmode_thumb.visible = true
					skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/rotframe.gif")
					skillmode_thumb_outline.visible = true
					
					#modify_cost_tooltip.visible = true
					modify_type_text.text = tr("ROT")
					
					if mainscreen.hand_modify_cost <= 1:
						modify_cost_text.text = str(mainscreen.rot_cost) + tr(" TOKEN")
					else:
						modify_cost_text.text = str(mainscreen.rot_cost) + tr(" TOKENS")
					
					modify_cost_tooltip.global_position.x = skill_tooltip.global_position.x
				#skill_tooltip.position.y -= (modify_tooltip_frame.size.y + (5* skill_tooltip.scale.y)) * skill_tooltip.scale.y
				
				
			elif mainscreen.hand_mode_remove == true:
				
				#skill_tooltip.visible = true
				
				skillmode_thumb.texture = load("res://Graphics/UI/skills/trash2.png")
				skillmode_thumb.visible = true
				skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/trash2frame.gif")
				skillmode_thumb_outline.visible = true
				
				#modify_cost_tooltip.visible = true
				modify_type_text.text = tr("REPLACE")
				
				if mainscreen.hand_modify_cost <= 1:
					modify_cost_text.text = str(mainscreen.hand_modify_cost) + tr(" TOKEN")
				else:
					modify_cost_text.text = str(mainscreen.hand_modify_cost) + tr(" TOKENS")
				
				modify_cost_tooltip.global_position.x = skill_tooltip.global_position.x
				#skill_tooltip.position.y -= (modify_tooltip_frame.size.y + (5* skill_tooltip.scale.y)) * skill_tooltip.scale.y
		
		setup_text_size()
		
@onready var tag_0 = $SkillTooltip/Tag0
@onready var tag_0_title = $SkillTooltip/Tag0/Tag0Title
@onready var tag_0_desc = $SkillTooltip/Tag0/Tag0Desc
@onready var tag_desc_container = $SkillTooltip/TagDescContainer


func _on_mouse_exited():
	mouse_is_in = false
	if is_dragging == false and mainscreen != null:
		#self.modulate = Color.BLACK
#		if view_only == false:
#			mainscreen.hide_combos_visualy()
		
		if interact_button.visible == false:
			
			clear_applied_perk_tooltip()
			
			var tween = self.create_tween()
			tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
			
			self.z_index = 0
			
			skill_tooltip.visible = false
			#modify_cost_tooltip.visible = false
			
			for x in tag_desc_container.get_children():
				tag_desc_container.remove_child(x)
				x.queue_free()
			
			grey_block.visible = true
		
		
		
		mouse_inside = false
		
		if self == mainscreen.mode_move_target_1 or self == mainscreen.mode_discard_target or self == mainscreen.mode_merge_target:
			pass
		else:
			if skill_tooltip_holder.get_child_count() == 0:
				skillmode_thumb.visible = false
				skillmode_thumb_outline.visible = false
		
var mouse_inside = false


@onready var cant_move_audio = $CantMoveAudio

@onready var skill_tooltip_holder = $SkillTooltipHolder

func _on_pressed():
	
	if mainscreen != null and view_only == false and shop_mode == false and target_select_mode == false:
		if mainscreen.hand_mode_norm == true:
			pass
		
		
		elif mainscreen.hand_mode_move == true and skillmode_thumb.visible == true:
			if mainscreen.mode_move_target_1 == null:
				mainscreen.mode_move_target_1 = self
				blip.play()
				
			elif mainscreen.tokens >= mainscreen.hand_modify_cost and mainscreen.mode_move_target_1 != self:
				
				if mainscreen.tokens <= mainscreen.hand_modify_cost + 5 and mainscreen.hand_modify_cost > 5 and skill_tooltip_holder.get_child_count() == 0 and mainscreen.confirm_action == true:
					skill_tooltip_holder.visible  = true
					var x = load("res://UIScripts/basic_tooltip.tscn")
					var xx : basic_tooltip = x.instantiate()
					xx.mainscreen = mainscreen
					skill_tooltip_holder.add_child(xx)
					var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO MOVE?[/color]\n\n(THIS WILL LEAVE YOU WITH LOW AMOUNT OF TOKENS!)")
					var pos = Vector2(skill_tooltip_holder.global_position.x, skill_tooltip_holder.global_position.y)
					xx.setup_tooltip_top_right(desc, pos)
					#highlight_trade_button.visible = true
					
					skill_tooltip.visible = false
					
					mainscreen.click_sfx.play()
					
					skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/moveframe.gif")
					skillmode_thumb_outline.visible = true
				
				else:
					
					if skill_tooltip_holder.get_child_count() > 0:
						for x in skill_tooltip_holder.get_child_count():
							skill_tooltip_holder.get_child(x).queue_free()
					
					skill_tooltip_holder.visible = false
					
					
					mainscreen.tokens -= mainscreen.hand_modify_cost
					mainscreen.moved_card.emit()
					var parent = self.get_parent()
					var myplace = self.get_index()
					var targetplace = mainscreen.mode_move_target_1.get_index()

					parent.move_child(self, targetplace)
					parent.move_child(mainscreen.mode_move_target_1, myplace)
					
					
					skillmode_thumb.visible = false
					skillmode_thumb_outline.visible = false
					mainscreen.mode_move_target_1.skillmode_thumb.visible = false
					
					mainscreen.mode_move_target_1.grab_focus()
					
					mainscreen.mode_move_target_1 = null
					
					
					if mainscreen.free_hand_modif > 0:
						mainscreen.free_hand_modif -= 1
					else:
						mainscreen.hand_modify_cost += mainscreen.modify_cost_scale
					blip.play()
					if mainscreen.modify_reset == true:
						mainscreen.hand_mode_norm = true
	#				else:
	#					mainscreen.disable_all_skill()
	#					mainscreen.queue_reenable = true
						
					if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 31:
						mainscreen.tutorial.unhighlight_nodes()
						await get_tree().create_timer(1).timeout
						mainscreen.tuto_current_step += 1

				
			elif mainscreen.mode_move_target_1 == self:
				mainscreen.mode_move_target_1 = null
				mainscreen.hand_mode_norm = true
			
			else:
				#mainscreen.sell_negative.play()
				cant_move_audio.play()
				mainscreen.mode_move_target_1 = null
				mainscreen.hand_mode_norm = true
				mainscreen.trigger_simple_popup("NOT ENOUGH TOKENS", "YOU NEED MORE TOKENS TO PERFORM THIS ACTION.")
				mainscreen.token_text.shake_hori()
				mainscreen.newday_animation.play("ScreenShake_weak")
		
		elif mainscreen.hand_mode_merge == true and skillmode_thumb.visible == true:
#			if mainscreen.mode_merge_target != null and mainscreen.mode_merge_target != self:
#				mainscreen.mode_merget_target = null
#
#			if mainscreen.mode_merge_target == self:
#				mainscreen.mode_merge_target = null
			if mainscreen.portrait_id == 6:
				if mainscreen.tokens >= mainscreen.hand_modify_cost * 10:
					
					mainscreen.tokens -= mainscreen.hand_modify_cost * 10
					
					#mainscreen.discarded_card.emit()
					
					grey_block.visible = true
					skillmode_thumb.visible = false
					skillmode_thumb_outline.visible = false
					
					level += 1
					remaining_repeat_count += 1
					mainscreen.full_deck.erase(str(mydictkey))
					
					mainscreen.full_deck[str(mydictkey)] = {
						"index": myindex,
						"stack": stack,
						"tags": tags,
						"level": level
					}
					
					setup_button()
					
					#mainscreen.remove_skill(self)
					
					
					
					if mainscreen.free_hand_modif > 0:
						mainscreen.free_hand_modif -= 1
					else:
						mainscreen.hand_modify_cost += mainscreen.modify_cost_scale
					
					blip.play()
					
					if mainscreen.modify_reset == true:
						mainscreen.hand_mode_norm = true
	#				else:
	#					mainscreen.disable_all_skill()
	#					mainscreen.queue_reenable = true
						
	#				if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 13:
	#					mainscreen.tutorial.unhighlight_nodes()
	#					await get_tree().create_timer(1).timeout
	#					mainscreen.tuto_current_step += 1
					
					#mainscreen.event_pickers_setup()
					
				else:
					cant_move_audio.play()
					#mainscreen.sell_negative.play()
					mainscreen.hand_mode_norm = true
					mainscreen.token_text.shake_hori()
					mainscreen.newday_animation.play("ScreenShake_weak")
					
			elif mainscreen.portrait_id == 8:	
				if mainscreen.tokens >= mainscreen.rot_cost:
					
					mainscreen.tokens -= mainscreen.rot_cost
					
					#mainscreen.discarded_card.emit()
					
					mainscreen.on_pill = true
					mainscreen.buy_queued_button.disabled = true
					mainscreen.skip_round_button.disabled = true
					mainscreen.hand_mode_norm = true
					mainscreen.remove_mode_button.disabled = true
					mainscreen.move_mode_button.disabled = true
					mainscreen.merge_mode_button.disabled = true
	
	
					grey_block.visible = true
					skillmode_thumb.visible = false
					skillmode_thumb_outline.visible = false
					
					mainscreen.removed_card.emit()
					#mainscreen.play_stop_audio.play()
					self.animation_player.play("inactive_bounce")
					self.remove_queued = true
					mainscreen.full_deck.erase(str(mydictkey))
				
					
					
					await get_tree().create_timer(0.1335*4*Engine.time_scale).timeout
					grey_block.visible = true
					skillmode_thumb.visible = false
					mainscreen.remove_skill(self)
					
					
					mainscreen.buy_queued_button.disabled = false
					mainscreen.skip_round_button.disabled = false
					mainscreen.remove_mode_button.disabled = false
					mainscreen.move_mode_button.disabled = false
					mainscreen.merge_mode_button.disabled = false
					
					for x in mainscreen.all_pill_buttons:
						x.is_disabled = false
					
					mainscreen.on_pill = false
					
					
					if mainscreen.modify_reset == true:
						mainscreen.hand_mode_norm = true
					else:
						mainscreen.hand_mode_merge = true
					
					#mainscreen.remove_skill(self)
					
					
					mainscreen.rot_cost += 3
					
					blip.play()
					
					if mainscreen.modify_reset == true:
						mainscreen.hand_mode_norm = true
	#				else:
	#					mainscreen.disable_all_skill()
	#					mainscreen.queue_reenable = true
						
	#				if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 13:
	#					mainscreen.tutorial.unhighlight_nodes()
	#					await get_tree().create_timer(1).timeout
	#					mainscreen.tuto_current_step += 1
					
					#mainscreen.event_pickers_setup()
					
				else:
					cant_move_audio.play()
					#mainscreen.sell_negative.play()
					mainscreen.hand_mode_norm = true
					mainscreen.token_text.shake_hori()
					mainscreen.newday_animation.play("ScreenShake_weak")
#
#			else:
#				mainscreen.mode_merge_target = self
#				blip.play()
#
		elif mainscreen.hand_mode_remove == true and skillmode_thumb.visible == true:
			
#			if mainscreen.mode_discard_target != null and mainscreen.mode_discard_target != self:
#				mainscreen.mode_discard_target = null
#
#			if mainscreen.mode_discard_target == self:
#				mainscreen.mode_discard_target = null
				if mainscreen.tokens >= mainscreen.hand_modify_cost and is_locked == false:
					if mainscreen.tokens <= mainscreen.hand_modify_cost + 5 and mainscreen.hand_modify_cost > 5 and skill_tooltip_holder.get_child_count() == 0 and mainscreen.confirm_action == true:
						skill_tooltip_holder.visible  = true
						var x = load("res://UIScripts/basic_tooltip.tscn")
						var xx : basic_tooltip = x.instantiate()
						xx.mainscreen = mainscreen
						skill_tooltip_holder.add_child(xx)
						var desc = tr("[center][color=firebrick]DO YOU REALLY WISH TO DISCARD?[/color]\n\n(THIS WILL LEAVE YOU WITH LOW AMOUNT OF TOKENS!)")
						var pos = Vector2(skill_tooltip_holder.global_position.x, skill_tooltip_holder.global_position.y)
						xx.setup_tooltip_top_right(desc, pos)
						#highlight_trade_button.visible = true
						
						skill_tooltip.visible = false
						
						mainscreen.click_sfx.play()
						
						skillmode_thumb_outline.texture = load("res://Graphics/UI/skills/trash2frame.gif")
						skillmode_thumb_outline.visible = true
					
					else:
					
						if skill_tooltip_holder.get_child_count() > 0:
							for x in skill_tooltip_holder.get_child_count():
								skill_tooltip_holder.get_child(x).queue_free()
						
						skill_tooltip_holder.visible = false
						
						mainscreen.tokens -= mainscreen.hand_modify_cost
						mainscreen.discarded_card.emit()
						mainscreen.discarded_cards_today += 1
						
						grey_block.visible = true
						skillmode_thumb.visible = false
						skillmode_thumb_outline.visible = false
						
						var ind = self.get_index()
						if mainscreen.queued_skills.get_child(ind+1) != null:
							mainscreen.queued_skills.get_child(ind+1).grab_focus()
						
						mainscreen.remove_skill(self)
						
						if mainscreen.free_hand_modif > 0:
							mainscreen.free_hand_modif -= 1
						else:
							mainscreen.hand_modify_cost += mainscreen.modify_cost_scale
						
						blip.play()
						if mainscreen.modify_reset == true:
							mainscreen.hand_mode_norm = true
						
						
						
						
		#				if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 13:
		#					mainscreen.tutorial.unhighlight_nodes()
		#					await get_tree().create_timer(1).timeout
		#					mainscreen.tuto_current_step += 1
						
						#mainscreen.event_pickers_setup()
					
				else:
					cant_move_audio.play()
					#mainscreen.sell_negative.play()
					mainscreen.hand_mode_norm = true
					mainscreen.token_text.shake_hori()
					mainscreen.newday_animation.play("ScreenShake_weak")
			
#			else:
#				mainscreen.mode_discard_target = self
#				blip.play()
		
		skill_tooltip.visible = false
		clear_applied_perk_tooltip()
		
		#modify_cost_tooltip.visible = false
		self.z_index = 0
		
		mainscreen.event_pickers_setup()
	
	elif shop_mode == true:
		mainscreen._on_all_cards_button_pressed(true)
		#blip.play()
		
	elif target_select_mode == true and mainscreen.edit_target_skill != null:
		#blip.play()
		if self.myindex != 1107 and self.myindex != 2106:
			mainscreen.edit_target_skill.myindex = self.myindex
			mainscreen.edit_target_skill.mydictkey = self.mydictkey
			mainscreen.edit_target_skill.stack = self.stack
			mainscreen.edit_target_skill.level = self.level
			
			mainscreen.edit_target_skill.setup_button()
			mainscreen.deck_display_holder.get_child(0).queue_free()
			
			mainscreen.all_cards_button.disabled = false
			mainscreen.remaining_cards_button.disabled = false
			mainscreen.discard_cards_button.disabled = false
			
			mainscreen.temp_chart.visible = false
		
		else:
			cant_move_audio.play()


	skill_tooltip.visible = false
		
@onready var blip = $blip

@onready var popup = $Popup
@onready var grey_block = $GreyBlock

@onready var interact_button = $InteractButton
@onready var drag_check_timer = $DragCheckTimer


func _input(event):
	if myindex != null and view_only == false:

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
		
		if event.is_action_pressed("right_click"):
			if mouse_is_in == false:
				if skill_tooltip_holder.get_child_count() > 0:
					for x in skill_tooltip_holder.get_child_count():
						skill_tooltip_holder.get_child(x).queue_free()
				
					skill_tooltip_holder.visible = false
					skillmode_thumb.visible = false
					skillmode_thumb_outline.visible = false
				
		if event.is_action_pressed("left_click"):
			if mouse_is_in == false:
				if skill_tooltip_holder.get_child_count() > 0:
					for x in skill_tooltip_holder.get_child_count():
						skill_tooltip_holder.get_child(x).queue_free()
				
					skill_tooltip_holder.visible = false
					skillmode_thumb.visible = false
					skillmode_thumb_outline.visible = false
#			animation_player.stop()
#			animation_player.play("inactive_bount")
#			if mouse_inside == true:
#				pass
#
#			else:
#				mainscreen.mode_move_target_1
#				mainscreen.mode_move_target_2
#

		#FOR DRAG AND ORDER SWITCH
#		if Input.is_action_just_pressed("left_click") and mouse_inside == true and mainscreen.hand_mode_remove == false:
#			if self.disabled == false:
#				is_pressed = true
#				drag_check_timer.start(0.01 * Engine.time_scale)
#
#		if event.is_action_released("left_click"):
#			is_pressed = false
#				#interact_button.visible = true
#			if is_dragging == true:
#				var numb = -1
#				var reorder = 0
#
#				for x in myparent.get_child_count():
#					numb += 1
#
#					var sib = myparent.get_child(numb)
#
#					if get_global_mouse_position().x > sib.global_position.x + 40:
#						reorder = sib.get_index() + 1
#
#
#
#				self.reparent(myparent)
#				myparent.move_child(self, reorder)
#				is_dragging = false
#				set_physics_process(false)
#				drag_check_timer.stop()
#				if dummy != null:
#					dummy.queue_free()
#				if old_dummy != null:
#					old_dummy.queue_free()
#				dummy = null
#				_on_mouse_exited()
#
#			if mouse_inside == true:
#				pass
#
#
#			elif self.scale > Vector2(1,1):
#
#				var tween = self.create_tween()
#				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
#
#				self.z_index = 0
#
#				grey_block.visible = true
#				interact_button.visible = false


			
			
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
		
		if old_dummy == null:
			old_dummy = dummy.duplicate()
	
		old_dummy.custom_minimum_size.x = 0
		dummy.add_sibling(old_dummy)
		
		myparent.move_child(old_dummy, dummy.get_index())
		myparent.move_child(dummy, target_order)
#		var sizetween = self.create_tween()
#		sizetween.tween_property(dummy, "custom_minimum_size:x", 0, 0.1)
#		await get_tree().create_timer(0.1).timeout
		
		old_dummy.custom_minimum_size.x = 80
		
		var sizetween3 = self.create_tween()
		sizetween3.tween_property(old_dummy, "custom_minimum_size:x", 0, 0.1)
		
		
		dummy.custom_minimum_size.x = 0
		var sizetween2 = self.create_tween()
		sizetween2.tween_property(dummy, "custom_minimum_size:x", 80, 0.1)
		
		await get_tree().create_timer(0.1*Engine.time_scale).timeout
		#old_dummy.queue_free()
		running_dummy = false
		
var is_dragging = false
var myparent

func _on_use_button_pressed():
	if view_only == false:
		#print("PRESSED")
		if myindex != null:
			if is_queued == false:
				mainscreen.add_queued_skill(self)
				#tag 3 = repeat
				if tags.has("3") == true:
					mainscreen.max_card_count += tags["3"]
			else:
				mainscreen.remove_queued_skill(self)
				if tags.has("3") == true:
					mainscreen.max_card_count -= tags["3"]
			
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
var old_dummy : TextureRect
func _on_drag_check_timer_timeout():
	if is_pressed == true:
		
		skill_tooltip.visible = false
		
		is_dragging = true
		self.scale *= 1.1
		dummy = mainscreen.dummy_texture.duplicate()
		self.add_sibling(dummy)
		get_parent().move_child(dummy, self.get_index())
		
		

		self.reparent(mainscreen.my_skills)
		#print("DRAGGING")
		set_physics_process(true)
		


var is_queued = false:
	set(value):
		is_queued = value
		has_repeated = false



func write_log():
	if remaining_repeat_count == 0:
		mainscreen.format_new_log("PLAYING COMMAND: " + str(ItemDic.norm_items[str(myindex)]["name"]))




#FLAGS
var starting_repeat_count = 0

var remaining_repeat_count = 0:
	set(value):
		if tags.keys().has("102") == true:
			value = 0
			remaining_repeat_count = 0
		
		
		if remaining_repeat_count == 0 and value != 0 and mainscreen != null:
			#mainscreen.format_new_log("COMBO! RETRIGGERING +1", true)
			pass
		
		#PARROT
		if value >= 3 and tag106_done == false:
			if tags.has("106") == true:
				value += tags["106"]
				tag106_done = true
				
				
		remaining_repeat_count = value
		
	
var has_repeated = false


var skill_triggered = false


@onready var effect_ui = $EffectUI
@onready var effect_text = $EffectUI/EffectText

var effect_tween

func play_bounce():
	
	
	mainscreen.boost_display_setup()
	
	#fall
	if mainscreen.changeamount < 0:
		
#		if mainscreen.changeamount < -10:
#			mainscreen.vfx_ap.play("highloss")
#
#
#		elif mainscreen.changeamount < -5:
#			mainscreen.vfx_ap.play("midloss")
		
		
		if (mainscreen.changeamount <= -10):# and mainscreen.gain_percent < -40) or mainscreen.changeamount < -15:
			if mainscreen.card_sfx_low_level == 1:
				mainscreen.card_sfx_low_1.play()
			elif mainscreen.card_sfx_low_level == 2:
				mainscreen.card_sfx_low_2.play()
			elif mainscreen.card_sfx_low_level == 3:
				mainscreen.card_sfx_low_3.play()
			else:
				mainscreen.card_sfx_low_4.play()
#				if mainscreen.card_sfx_level > 4:
#					mainscreen.card_sfx_4.pitch_scale += 0.1
				
			mainscreen.card_sfx_low_level += 1
			animation_player.stop()
			animation_player.play("megaBounce")
		elif mainscreen.changeamount < -5:
			animation_player.stop()
			animation_player.play("big_bounce")
		else:
			animation_player.stop()
			animation_player.play("bounce")	
			
		mainscreen.new_day_low.play()
		mainscreen.price_dropped.emit()
	
	#rise
	elif mainscreen.changeamount >= 0:
		
		if (mainscreen.changeamount >= 10):# and mainscreen.gain_percent > 50 * mainscreen.today_rework_week) or mainscreen.changeamount > 20:
		
			#mainscreen.vfx_ap.play("midgain")
			animation_player.stop()
			animation_player.play("megaBounce")
			
			mainscreen.new_day_high.volume_db = 13
			mainscreen.new_day_high.play()
			

#			if mainscreen.card_sfx_level == 1:
#				mainscreen.card_sfx_1.play()
#			elif mainscreen.card_sfx_level == 2:
#				mainscreen.card_sfx_2.play()
#			elif mainscreen.card_sfx_level == 3:
#				mainscreen.card_sfx_3.play()
#			elif mainscreen.card_sfx_level == 4:
#				mainscreen.card_sfx_4.play()
#			elif mainscreen.card_sfx_level == 5:
#				mainscreen.card_sfx_5.play()
#			elif mainscreen.card_sfx_level == 6:
#				mainscreen.card_sfx_6.play()
#			elif mainscreen.card_sfx_level == 7:
#				mainscreen.card_sfx_7.play()
#			elif mainscreen.card_sfx_level == 8:
#				mainscreen.card_sfx_8.play()
#			elif mainscreen.card_sfx_level == 9:
#				mainscreen.card_sfx_9.play()
#			elif mainscreen.card_sfx_level == 10:
#				mainscreen.card_sfx_10.play()
#			elif mainscreen.card_sfx_level == 11:
#				mainscreen.card_sfx_11.play()
#
#			else:
#				mainscreen.card_sfx_12.play()
	#				if mainscreen.card_sfx_level > 4:
	#					mainscreen.card_sfx_4.pitch_scale += 0.1
					
			mainscreen.card_sfx_level += 1
			
		elif mainscreen.changeamount > 5:
			animation_player.stop()
			animation_player.play("big_bounce")
			mainscreen.new_day_high.volume_db = 11
			mainscreen.new_day_high.play()
			
		else:
			animation_player.stop()
			animation_player.play("bounce")	
			mainscreen.new_day_high.volume_db = 10
			mainscreen.new_day_high.play()
#
#		elif mainscreen.changeamount > 5:
#			mainscreen.vfx_ap.play("midgain")
		
		
		if mainscreen.frame_sprite_gain.visible == true:
			if mainscreen.frame_sprite_gain.frame != 5 and mainscreen.gain_percent > (300*mainscreen.today_rework_week) and mainscreen.high_gain_ambience.volume_db != 0:
				mainscreen.vfx_ap.play("highgain")
				mainscreen.value_outline_2.visible = true
				mainscreen.high_gain_ambience.volume_db = -3
				
#			else:
#				if mainscreen.high_gain_ambience.volume_db != 0 and mainscreen.gain_percent > (1000*mainscreen.today_rework_week):
#					mainscreen.vfx_ap.play("megagain")
#					mainscreen.value_outline_highlight.visible = true
#					mainscreen.high_gain_ambience.volume_db = 0
#				elif mainscreen.frame_sprite_gain.frame == 6:
#					mainscreen.vfx_ap.play("megagain_flash")
#					mainscreen.value_outline_highlight.visible = true
#					mainscreen.high_gain_ambience.volume_db = 3
				
		elif mainscreen.gain_percent > 100:
				mainscreen.vfx_ap.play("midgain")
				mainscreen.value_outline_1.visible = true
				
				if mainscreen.high_gain_ambience.playing == false:
					mainscreen.high_gain_ambience.volume_db = -6
					mainscreen.high_gain_ambience.play()
				
				
				
		
		mainscreen.price_raised.emit()
	
	

		
	
	
	

func show_effect():
	if mainscreen.card_popup == true:
		if effect_tween == null:
			effect_tween = self.create_tween()
		else:
			effect_tween.stop()
		
		effect_tween = self.create_tween()
		effect_tween.set_trans(Tween.TRANS_EXPO)
		
		effect_ui.modulate = Color(1,1,1,0)
		effect_ui.modulate = Color(1,1,1,1)
		if mainscreen.changeamount > 0:
			effect_text.text = "[center][color=green]+" + str(mainscreen.changeamount) + "%"
		else:
			effect_text.text = "[center][color=firebrick]" + str(mainscreen.changeamount) + "%"
		
		
		effect_tween.tween_property(effect_ui, "modulate:a", 0, 1*Engine.time_scale)
		effect_tween.play()
	

@onready var conditional_viewer = $ConditionalViewer
@onready var combo_effect = $ComboEffect
@onready var big_bounce_effect = $BigBounceEffect

@onready var combo_player = $ComboPlayer


@onready var lock_thumb = $LockThumb


var is_locked = false:
	set(value):
		if value == true and is_locked == false:
			mainscreen.locked_card.emit()
			if ItemDic.has_method("on_lock_" + str(myindex)) == true:
				var c = Callable(ItemDic, "on_lock_" + str(myindex))
				c.call(mainscreen, self)
		elif value == false and is_locked == true:
			remaining_repeat_count = level
			remaining_repeat_count += mainscreen.base_skill_repeat_count
			
		is_locked = value
		
		if remove_queued == false:
			lock_thumb.texture = load("res://Graphics/UI/remakeskillicons/lock.png")
		else:
			lock_thumb.texture = load("res://Graphics/UI/remakeskillicons/broken_lock.png")
			
		if is_locked == true:
			lock_thumb.visible = true
		else:
			lock_thumb.visible = false


@onready var applied_passives = $AppliedPassives
@onready var applied_passive_frame = $AppliedPassives/AppliedPassiveFrame
@onready var applied_passive_h_box_container = $AppliedPassives/AppliedPassiveHBoxContainer
#@onready var applied_passive_0 = $AppliedPassives/AppliedPassiveHBoxContainer/AppliedPassive0
@onready var applied_passive_0 = $AppliedPassives/AppliedPassive0



func setup_applied_perk_tooltip():
	#RAPIDFIRE
	if mainscreen.all_passive_indexes.has(2002):
		
		if get_index() == 0:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2002"]["thumbnail"]
			new.visible = true
	
	#RAPIDFIRE+
	if mainscreen.all_passive_indexes.has(2502):
		
		if get_index() == 0:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2502"]["thumbnail"]
			new.visible = true
			
	#copycat
	if mainscreen.all_passive_indexes.has(2032):
		
		if get_index() == 0:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2032"]["thumbnail"]
			new.visible = true
			
	#runners up
	if mainscreen.all_passive_indexes.has(2049):
		
		if get_index() == 1:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2049"]["thumbnail"]
			new.visible = true
			
	
	#the long
	if mainscreen.all_passive_indexes.has(2055):
		var is_target = true
		if mycolor == "RED":
			is_target = false
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.mycolor == "GREEN" and x.get_index() < get_index():
					is_target = false
				
		if is_target == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2055"]["thumbnail"]
			new.visible = true
			
	#the short
	if mainscreen.all_passive_indexes.has(2054):
		var is_target = true
		
		if mycolor == "GREEN":
			is_target = false
			
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x.mycolor == "RED" and x.get_index() < get_index():
					is_target = false
				
		if is_target == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2054"]["thumbnail"]
			new.visible = true
	
	#UNDERDOG
	if mainscreen.all_passive_indexes.has(2056):
		var underdog = true
		
		if mycolor == "GREEN":
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					if x.mycolor == "GREEN" and x != self:
						underdog = false
						
		if mycolor == "RED":
			for x in mainscreen.queued_skills.get_children():
				if x is MySkillButton:
					if x.mycolor == "RED" and x != self:
						underdog = false
					
		if underdog == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2056"]["thumbnail"]
			new.visible = true
	
	
	#JOKER
	if mainscreen.all_passive_indexes.has(2057):
		var joker = false
		var prevcard : MySkillButton
		var prevprevcard : MySkillButton
		
		if self.get_index() > 0:
			prevcard = mainscreen.queued_skills.get_child(get_index() - 1)
		
		if self.get_index() > 1:
			prevprevcard = mainscreen.queued_skills.get_child(get_index() - 2)
		
		
		if prevcard.myindex == myindex and prevprevcard.myindex == myindex:
			joker = true
					
		if joker == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2057"]["thumbnail"]
			new.visible = true
	
	
	#hot temp
	if mainscreen.all_passive_indexes.has(2048):
		
		if get_index() == mainscreen.queued_skills.get_child_count() - 1:# or get_index() == mainscreen.queued_skills.get_child_count() - 2:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2048"]["thumbnail"]
			new.visible = true
			
	
	#final sprint
	if mainscreen.all_passive_indexes.has(2023):
		
		if get_index() == mainscreen.queued_skills.get_child_count() - 1 or get_index() == mainscreen.queued_skills.get_child_count() - 2:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2023"]["thumbnail"]
			new.visible = true
	
	#RESTRUCTURING
	if mainscreen.all_passive_indexes.has(10014):
		
		if get_index() == mainscreen.queued_skills.get_child_count() - 1:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["10014"]["thumbnail"]
			new.visible = true
			
	#final sprint+
	if mainscreen.all_passive_indexes.has(2501):
		
		if get_index() == mainscreen.queued_skills.get_child_count() - 1 or get_index() == mainscreen.queued_skills.get_child_count() - 2 or get_index() == mainscreen.queued_skills.get_child_count() - 3 or get_index() == mainscreen.queued_skills.get_child_count() - 4:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2501"]["thumbnail"]
			new.visible = true
			
			
	
	#not my business
	if mainscreen.all_passive_indexes.has(2030):
		
		if get_index() == mainscreen.queued_skills.get_child_count() - 1:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2030"]["thumbnail"]
			new.visible = true
			
	
	#oil shock
	if mainscreen.all_passive_indexes.has(10022):
		
		if mycolor == "RED":
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["10022"]["thumbnail"]
			new.visible = true
			
	#archer
	if mainscreen.all_passive_indexes.has(2058):
		
		if conditional_arrow.visible == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2058"]["thumbnail"]
			new.visible = true
	
	
	#HOSTILE
	if mainscreen.all_passive_indexes.has(2034):
		var only = true
		
		if id.has(6) == false:
			only = false
			
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x != self and x.id.has(6):
					only = false
		
		if id.has(6) and only == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2034"]["thumbnail"]
			new.visible = true
	
	#BIRDLIKE
	if mainscreen.all_passive_indexes.has(2005):
		
		if id.has(3):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2005"]["thumbnail"]
			new.visible = true
			
	#AUTOMATIVE
	if mainscreen.all_passive_indexes.has(2038):
		
		var only = true
		
		if id.has(2) == false:
			only = false
			
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x != self and x.id.has(2):
					only = false
				
		if id.has(2) and only == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2038"]["thumbnail"]
			new.visible = true
			
	#social
	if mainscreen.all_passive_indexes.has(2015):
		
		if id.has(4):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2015"]["thumbnail"]
			new.visible = true
	
	#mining
	if mainscreen.all_passive_indexes.has(2040):
		
		if id.has(7):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2040"]["thumbnail"]
			new.visible = true
			
	#gorilla
	if mainscreen.all_passive_indexes.has(2019):
		
		if id.has(8):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2019"]["thumbnail"]
			new.visible = true
	
	#consumer
	if mainscreen.all_passive_indexes.has(2037):
		
		if id.has(9):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2037"]["thumbnail"]
			new.visible = true
			
	
	#revolutionary
	if mainscreen.all_passive_indexes.has(2035):
#		var only = true
#
#		if id.has(11) == false:
#			only = false
#
#		for x in mainscreen.queued_skills.get_children():
#			if x != self and x.id.has(11):
#				only = false
				
		if id.has(11):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2035"]["thumbnail"]
			new.visible = true
	
	
	#one-tool
	if mainscreen.all_passive_indexes.has(2036):
		
		var only = true
		
		if id.has(12) == false:
			only = false
			
		for x in mainscreen.queued_skills.get_children():
			if x is MySkillButton:
				if x != self and x.id.has(12):
					only = false
				
		if id.has(12) and only == true:
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2036"]["thumbnail"]
			new.visible = true
	
#	#control freak
#	if mainscreen.all_passive_indexes.has(2039):
#
#		if id.has(13):
#			var new = applied_passive_0.duplicate()
#			applied_passive_h_box_container.add_child(new)
#			new.texture = PassiveDic.norm_items["2039"]["thumbnail"]
#			new.visible = true
			
	
	#poach
	if mainscreen.all_passive_indexes.has(2006):
		
		if id.has(0) or id.has(1):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2006"]["thumbnail"]
			new.visible = true
	
	#feed
	if mainscreen.all_passive_indexes.has(2018):
		
		if id.has(0) or id.has(1):
			var new = applied_passive_0.duplicate()
			applied_passive_h_box_container.add_child(new)
			new.texture = PassiveDic.norm_items["2018"]["thumbnail"]
			new.visible = true
			
			
	if applied_passive_h_box_container.get_child_count() > 0:
		applied_passives.visible = true
		mainscreen.guide_combo.visible = false
		
		applied_passive_h_box_container.size.x = 0
		
		applied_passives.position.x = 0 - ((applied_passive_h_box_container.size.x - self.size.x) / 2)
		applied_passive_frame.size.x = applied_passive_h_box_container.size.x + 8
		applied_passive_frame.size.y = applied_passive_h_box_container.size.y + 8
		
		applied_passive_frame.position.x = applied_passive_h_box_container.position.x - 4
		applied_passive_frame.position.y = applied_passive_h_box_container.position.y - 4
		applied_passive_frame.visible = true
	
	
func clear_applied_perk_tooltip():
	applied_passives.visible = false
	applied_passive_frame.visible = false
	mainscreen.guide_combo.visible = true
	for x in applied_passive_h_box_container.get_children():
		x.queue_free()
		
@onready var conditional_arrow = $ConditionalArrow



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
	
	
@onready var tooltip_name_tag = $SkillTooltip/TooltipNameTag
@onready var type_tag = $SkillTooltip/Type/TypeTag
@onready var tooltip_desc_tag = $SkillTooltip/TooltipDescTag

func _ready():
	adjust_font_size(tooltip_name_tag, 16, 8, 17)
	adjust_font_size(type_tag, 16, 8, 16)
	
	
	
func setup_text_size():
	
	adjust_font_size(tooltip_desc_tag, 16, 8, 105)
	adjust_font_size(tooltip_name, 20, 8, 16)
	adjust_font_size(type_desc_1, 16, 8, 17)



func _on_focus_entered():
	_on_mouse_entered()
	setup_focuses()
	
func setup_focuses():
	var par = get_parent()
	var ind = get_index()
	
	if view_only == false:
		if par.get_child(ind + 1) != null:
			if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 31:
				if self.get_index() == 5:
					focus_neighbor_right = par.get_child(ind + 2).get_path()
			else:
				focus_neighbor_right = par.get_child(ind + 1).get_path()
		else:
			focus_neighbor_right = NodePath("")
		if ind != 0:
			if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 31:
				if self.get_index() == 7:
					focus_neighbor_left = par.get_child(ind -2).get_path()
			else:
				focus_neighbor_left = par.get_child(ind - 1).get_path()
		else:
			focus_neighbor_left = NodePath("")
		
		if mainscreen != null:
			focus_neighbor_bottom = mainscreen.guide_combo.get_path()
			focus_neighbor_top = mainscreen.remove_mode_button.get_path()
			
			
	elif view_only == true:
		if par.get_child(ind + 1) != null:
			if par.get_child(ind + 1).visible == true:
				focus_neighbor_right = par.get_child(ind + 1).get_path()
		else:
			focus_neighbor_right = NodePath("")
			
		if ind != 0:
			if par.get_child(ind - 1).visible == true:
				focus_neighbor_left = par.get_child(ind - 1).get_path()
		else:
			focus_neighbor_left = NodePath("")
		
		if par.get_child(ind + 10) != null:
			if par.get_child(ind + 10).visible == true:
				focus_neighbor_bottom = par.get_child(ind + 10).get_path()
		else:
			if par is deckdis:
				if par.prev_page_button != null:
					if ind%10 < 5:
						focus_neighbor_bottom = par.prev_page_button
					else:
						focus_neighbor_bottom = par.next_page_button
	
			else:
				focus_neighbor_bottom = NodePath("")
		
		if ind >= 10:
			if par.get_child(ind - 10).visible == true:
				focus_neighbor_top = par.get_child(ind - 10).get_path()
		
		else:
			if par is deckdis:
				if par.close_button != null:
					focus_neighbor_top = par.close_button
					
		


func _on_focus_exited():
	_on_mouse_exited()
	
	if mouse_is_in == false:
		if skill_tooltip_holder.get_child_count() > 0:
			for x in skill_tooltip_holder.get_child_count():
				skill_tooltip_holder.get_child(x).queue_free()
		
			skill_tooltip_holder.visible = false
			skillmode_thumb.visible = false
			skillmode_thumb_outline.visible = false
			
