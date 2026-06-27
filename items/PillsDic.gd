extends Node

class_name pilldic
#var norm_item_pool : Array = ["1","11",]
var rare_pill_pool : Array = ["0"]
var uncommon_pill_pool : Array = ["11","13","6"]
var norm_item_pool : Array = ["1","2","3","4","5","7","8","9","10",]
var all_pills: Array = ["0","1","2","3","4","5","6","7","8","9","10",]
#var norm_item_pool : Array = ["2",]
var norm_items : Dictionary = {
	"0" : {
		"name" : tr("WHITE POWDER"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_whitepowder.png"),
		"desc" : "INCREASE CURRENT TICK BY 1",
		"cost" : 2,
		"sellcost" : 1
	},
	"1" : {
		"name" : tr("SLEEPING PILL"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_sleepingpill.png"),
		"desc" : "DELETE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	"2" : {
		"name" : tr("PAINKILLER"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill1.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"3" : {
		"name" : tr("ANTI-DEPRESSANT"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_antidepr.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"4" : {
		"name" : tr("RELAXANT"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_relax.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"5" : {
		"name" : tr("STIMULANT"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_stimulant.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"6" : {
		"name" : tr("PSYCHEDELIC"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_psy.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"7" : {
		"name" : tr("COCKTAIL"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_cock.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"8" : {
		"name" : tr("VITAMINS"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_vitamin.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"9" : {
		"name" : tr("DEWORMER"),
		"thumbnail" : load("res://Graphics/UI/consumable/dewormer.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"10" : {
		"name" : tr("DIGESTIVE"),
		"thumbnail" : load("res://Graphics/UI/consumable/pill_digest.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"11" : {
		"name" : tr("ICE"),
		"thumbnail" : load("res://Graphics/UI/consumable/ice.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"12" : {
		"name" : tr("PANACEA"),
		"thumbnail" : load("res://Graphics/UI/consumable/panacea.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	"13" : {
		"name" : tr("POISON PILL"),
		"thumbnail" : load("res://Graphics/UI/consumable/poison_pill.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	
	"999" : {
		"name" : tr("LOCKED"),
		"thumbnail" : load("res://Graphics/UI/consumable/empty.png"),
		"desc" : "DUPLICATE NEXT CARD USED",
		"cost" : 2,
		"sellcost" : 1
	},
	
	
}

func can_be_spawned_0(mainscreen:main, mybutton = null):
	return false
	
func active_pill_0(mainscreen:main, mybutton = null):
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	mainscreen.hand_mode_norm = true
	mainscreen.remove_mode_button.disabled = true
	mainscreen.move_mode_button.disabled = true
	mainscreen.merge_mode_button.disabled = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false

	var action_done = 0
	
	while action_done < 5:
		var target = mainscreen.queued_skills.get_child(0)
		if target is MySkillButton:
			if target.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			
			mainscreen.full_deck.erase(str(target.mydictkey))
			target.remove_queued = true
			target.animation_player.play("inactive_bounce")
			
			action_done += 1
			await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
			target.grey_block.visible = true
			target.skillmode_thumb.visible = false
			mainscreen.remove_skill(target)
			await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
		
	
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	mainscreen.remove_mode_button.disabled = false
	mainscreen.move_mode_button.disabled = false
	mainscreen.merge_mode_button.disabled = false
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false

func can_use_0(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
	
func setup_desc_0(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHEN MARKET IS OPEN, PERMANENTLY DELETE FIRST FIVE CARDS IN QUEUE AND REDRAW THEM.")
	
	return desc
	

func can_be_spawned_1(mainscreen:main, mybutton = null):
	return true
	
func active_pill_1(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	var target_price : float = mainscreen.current_price - 10
	
	if target_price < 1.00:
		target_price = 1.00
	
	if mainscreen.current_price < 1:
		target_price = mainscreen.current_price
		
	var vol : float = ((target_price/mainscreen.current_price)-1)
	
	mainscreen.pill_tick = true
	
	print("##########", vol)
	print("##########", mainscreen.new_stock.base_volatility)
	mainscreen.new_stock.base_volatility =(vol)
	print("##########", mainscreen.new_stock.base_volatility)
	
#	mainscreen.new_stock.check_data(1, 9)
#	mainscreen.new_day_for(1)
	
	mainscreen.new_stock.check_data(ItemDic.norm_items[str(2001)]["cost"], ItemDic.norm_items[str(2001)]["cost_dir"])
	mainscreen.queued_tick += 1
#
#
#
	mainscreen.is_play_queued = true
#
	await get_tree().create_timer(1 * Engine.time_scale).timeout
	
#	mainscreen.queued_tick = 0
#	mainscreen.is_play_queued = false
#
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false
	mainscreen.enable_all_skill()

func can_use_1(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_tick == 0 and mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
func setup_desc_1(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHEN MARKET IS OPEN, PRICE -$10.\n\nTHIS PILL CANNOT SET PRICE TO BELOW $1.")
	
	return desc
	


func can_be_spawned_2(mainscreen:main, mybutton = null):
	if mainscreen.tutorial_enabled == false:
		return true
	else:
		return false
	
	
func active_pill_2(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	mainscreen.end_day_shop.confirm_event_button.disabled = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	mainscreen.end_day_shop._on_reroll_event_button_pressed(true)
	await get_tree().create_timer(0.5 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	mainscreen.end_day_shop.confirm_event_button.disabled = false

func can_use_2(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.shop_loaded == true: 
		if mainscreen.end_day_shop.weekly_event.visible == true:
			return true
		else:
			return false
	else:
		return false
	
func setup_desc_2(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED DURING WEEKLY EVENT SELECTION, REROLL EVENT.")
	
	return desc
	
	
	
func can_be_spawned_3(mainscreen:main, mybutton = null):
	if randi_range(1,2) == 1:
		return true
	else:
		return false
#	pass
	
func active_pill_3(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	if mainscreen.tokens <= 25:
		mainscreen.tokens *= 2.0
	else:
		mainscreen.tokens += 25
		
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_3(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false:
		return true
	else:
		return false
	
func setup_desc_3(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("DOUBLES TOKENS. \n(MAX +25)")
	
	return desc
	
	


func can_be_spawned_4(mainscreen:main, mybutton = null):
	return true
	

func active_pill_4(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	if mainscreen.queued_skills.get_child(0).myindex != null:
		mainscreen.hand_modify_cost = 0
#	elif mainscreen.shop_loaded == true:
#		if mainscreen.end_day_shop.shop_slots.visible == true:
#			mainscreen.end_day_shop.reroll_cost = 2
#		elif mainscreen.end_day_shop.real_shop.visible == true:
#			mainscreen.end_day_shop.realshop_reroll_cost = 10
	
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_4(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
#		if mainscreen.shop_loaded == true:
#			if mainscreen.end_day_shop.shop_slots.visible == true or mainscreen.end_day_shop.real_shop.visible == true:
#				return true
#			else:
#				return false
#		else:
		if mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false	
		
	else:
		return false
	
func setup_desc_4(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHEN MARKET IS OPEN, RESET COST FOR MOVING AND DISCARDING CARDS.")
	
	return desc


func can_be_spawned_5(mainscreen:main, mybutton = null):
	return true
	
func active_pill_5(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	if mainscreen.queued_skills.get_child(0).myindex != null:
		var target : MySkillButton = mainscreen.queued_skills.get_child(0)
		target.level += 1
		target.remaining_repeat_count += 1
		
		target.setup_button(false, true)
		
		

			
		
		
	
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_5(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
func setup_desc_5(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHILE MARKET IS OPEN, GIVE PERMANENT +1 TRIGGER COUNT TO THE FIRST CARD IN QUEUE.")
	
	return desc
	
	



func can_be_spawned_6(mainscreen:main, mybutton = null):
#
#	if ItemDic.legend_posi_pool.size() >=3 and ItemDic.legend_nega_pool.size() >=3:
#		return true
#	else:
#		return false
#
	return true
		
func active_pill_6(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	if mainscreen.shop_loaded == true:
		if mainscreen.end_day_shop.shop_slots.visible == true:
			mainscreen.end_day_shop._on_reroll_shop_pressed(true, true)
	
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_6(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.shop_loaded == true:
		if mainscreen.end_day_shop.slot_1.visible == true:
			return true
		else:
			return false
			
	else:
		return false
	
func setup_desc_6(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("IF USED DURING CARD SELECTION, REPLACE ALL CARDS WITH RANDOM RARE CARDS.")
	
	return desc



func can_be_spawned_7(mainscreen:main, mybutton = null):
	#pass
	if randi_range(1,2) == 1:
		return true
	else:
		return false


func active_pill_7(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	var n = 0
	for x in mainscreen.pill_hbox.get_child_count():
		var target = mainscreen.pill_hbox.get_child(n)
		if target.myindex == null:
			var pool = ["1","2","3","4","5","8","9","10",]
			
			var vv = pool.pick_random()
			
			if randi_range(1,133) == 1:
				vv = uncommon_pill_pool.pick_random()
				
#			if vv == "3":
#				if randi_range(1,3) == 1:
#					vv = pool.pick_random()
				
			mainscreen.add_new_pill(int(vv))
			
			target.animation_player.play("Shake")
			await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
			
		else:
			n += 1
	
	await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_7(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false:
		return true
	else:
		return false
	
func setup_desc_7(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("FILL UP ALL EMPTY PILL SLOTS WITH RANDOM PILLS.\n\n(CANNOT CREATE ANOTHER COCKTAIL)")
	
	return desc




func can_be_spawned_8(mainscreen:main, mybutton = null):
	
	return true

func active_pill_8(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
	
	mainscreen.card_modif_mult += 0.01
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_8(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false:
		return true
	else:
		return false
	
func setup_desc_8(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("ALL CARDS' PRICE MODIFYING EFFECTS ARE PERMANENTLY BUFFED BY +0.01X.")
	
	return desc
	
	



func can_be_spawned_9(mainscreen:main, mybutton = null):
	
	return true
	
	
func active_pill_9(mainscreen:main, mybutton = null):
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	mainscreen.hand_mode_norm = true
	mainscreen.remove_mode_button.disabled = true
	mainscreen.move_mode_button.disabled = true
	mainscreen.merge_mode_button.disabled = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false

	var action_done = 0
	
	while action_done < 2:
		var target = mainscreen.queued_skills.get_child(0)
		if target is MySkillButton:
			if target.remove_queued == false:
				mainscreen.removed_card.emit()
				#mainscreen.play_stop_audio.play()
			
			mainscreen.full_deck.erase(str(target.mydictkey))
			target.remove_queued = true
			target.animation_player.play("inactive_bounce")
			
			action_done += 1
			await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
			target.grey_block.visible = true
			target.skillmode_thumb.visible = false
			mainscreen.remove_skill(target)
			await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
		
	
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	mainscreen.remove_mode_button.disabled = false
	mainscreen.move_mode_button.disabled = false
	mainscreen.merge_mode_button.disabled = false
	
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false

func can_use_9(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
	
func setup_desc_9(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHEN MARKET IS OPEN, PERMANENTLY DELETE FIRST TWO CARDS IN QUEUE AND REDRAW THEM.")
	
	return desc




	


func can_be_spawned_10(mainscreen:main, mybutton = null):
	
	return true

func active_pill_10(mainscreen:main, mybutton = null):
	
	print("12-22 PILL 10")
	mainscreen.on_pill = true
	mainscreen.buy_queued_button.disabled = true
	mainscreen.skip_round_button.disabled = true
	mainscreen.hand_mode_norm = true
	mainscreen.remove_mode_button.disabled = true
	mainscreen.move_mode_button.disabled = true
	mainscreen.merge_mode_button.disabled = true
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false

	var action_done = 0
	var forcount = mainscreen.skill_slot
	
	mainscreen.back_to_home_button.disabled = true
	
	while action_done < forcount:
		print("12-22 PILL 10 ACTION COUNT IS ", action_done)
		var target = mainscreen.queued_skills.get_child(0)
		if target is MySkillButton:
			if target.is_locked == false:
				if mainscreen.is_currently_discarding != null and mainscreen.is_currently_discarding != mybutton:
					await mainscreen.discarding_finished
					mainscreen.on_pill = true
					mainscreen.buy_queued_button.disabled = true
					mainscreen.skip_round_button.disabled = true
					mainscreen.hand_mode_norm = true
					mainscreen.remove_mode_button.disabled = true
					mainscreen.move_mode_button.disabled = true
					mainscreen.merge_mode_button.disabled = true
					
					for xxx in mainscreen.all_pill_buttons:
						xxx.is_disabled = true
						xxx.interact_button.visible = false
						
				mainscreen.is_currently_discarding = mybutton
				target.animation_player.play("inactive_bounce")
				await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
				target.grey_block.visible = true
				target.skillmode_thumb.visible = false
				mainscreen.remove_skill(target)
				mainscreen.generic_button_audio.play()
				await get_tree().create_timer(0.1335 * Engine.time_scale).timeout
			
			action_done += 1
		else:
			target.free()
	
	mainscreen.back_to_home_button.disabled = false
	
	mainscreen.buy_queued_button.disabled = false
	mainscreen.skip_round_button.disabled = false
	mainscreen.remove_mode_button.disabled = false
	mainscreen.move_mode_button.disabled = false
	mainscreen.merge_mode_button.disabled = false
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
	
	mainscreen.on_pill = false
	mainscreen.is_currently_discarding = null
	mainscreen.discarding_finished.emit()
		
func can_use_10(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
	
func setup_desc_10(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("IF USED WHEN MARKET IS OPEN, DISCARD AND REDRAW ALL CARDS IN QUEUE.")
	
	return desc
	




func can_be_spawned_11(mainscreen:main, mybutton = null):
	
	return true

func active_pill_11(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
	
	mainscreen.card_modif_mult += 1
	mainscreen.card_modif_temp += 1
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_11(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false and mainscreen.queued_skills.get_child(0) is MySkillButton:
		if mainscreen.queued_tick == 0 and mainscreen.queued_skills.get_child(0).myindex != null and mainscreen.buy_queued_button.disabled == false:
			return true
		else:
			return false
	else:
		return false
	
func setup_desc_11(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") +tr("IF USED WHEN MARKET IS OPEN, ALL CARDS' PRICE MODIFYING EFFECTS ARE TEMPORARILY BUFFED BY +1.00X FOR THE DAY.")
	
	return desc
	





func can_be_spawned_12(mainscreen:main, mybutton = null):
	return true
	
func active_pill_12(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	mainscreen.tokens += 20
		
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_12(mainscreen:main, mybutton = null) -> bool:
	if mainscreen.on_pill == false:
		return true
	else:
		return false
	
func setup_desc_12(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("+20 TOKENS.")
	
	return desc






func can_be_spawned_13(mainscreen:main, mybutton = null):
	return true
	
func active_pill_13(mainscreen:main, mybutton = null):
	
	mainscreen.on_pill = true
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = true
		x.interact_button.visible = false
		
	var target = mainscreen.all_passive_buttons.pick_random()
	
	while target.myindex == 2020 or target.myindex >= 2500:
		target = mainscreen.all_passive_buttons.pick_random()
	
	mainscreen.add_new_passive_button(target.myindex, true)
	
	target.animation_player.play("bounce")
	
	await get_tree().create_timer(0.25 * Engine.time_scale).timeout
	
	for x in mainscreen.all_pill_buttons:
		x.is_disabled = false
		
	mainscreen.on_pill = false
	
func can_use_13(mainscreen:main, mybutton = null) -> bool:
	
	var n = 0
	var has_other_passives = false
	for x in mainscreen.all_passive_indexes.size():
		if mainscreen.all_passive_indexes[n] != 2009 and mainscreen.all_passive_indexes[n] < 2500:
			has_other_passives = true
		n += 1
	
	
	if mainscreen.on_pill == false and has_other_passives == true and mainscreen.queued_tick == 0:
		return true
	else:
		return false
	
func setup_desc_13(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("[color=goldenrod][b]RARE[/b][/color]\n\n") + tr("ADD A STACK ON A RANDOM NON-CURSED PERK.")
	
	return desc






func setup_desc_999(mainscreen:main = null, mybutton = null) -> String:

	var desc = tr("PILL NOT FOUND YET")
	
	return desc
