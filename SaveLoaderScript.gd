extends Node

class_name  sl

@export var main_screen: main

var current_save_num = SaveNum.save_number


func save_game():
	var save_data : SaveLoader = SaveLoader.new()
	
	
	save_data.tutorial_enabled = main_screen.tutorial_enabled
	save_data.difficulty = main_screen.difficulty
	
	#VARIABLES TO SAVE
	
	#BALANCE RELATED
	save_data.balance = main_screen.balance
	
	save_data.total_value = main_screen.total_value
	save_data.prev_total_value = main_screen.prev_total_value
	save_data.phase_start_value = main_screen.phase_start_value
	save_data.today_value_change = main_screen.today_value_change
	
	
	
	#PLAYER RELATED
	save_data.health = main_screen.health
	save_data.sanity = main_screen.sanity
	save_data.reputation = main_screen.reputation
	save_data.excitement = main_screen.excitement
	
	save_data.max_health = main_screen.max_health
	save_data.max_sanity = main_screen.max_sanity
	save_data.max_reputation = main_screen.max_reputation
	save_data.max_excitement = main_screen.max_excitement
	
	save_data.level = main_screen.level
	save_data.experience = main_screen.experience
	save_data.experience_mult = main_screen.experience_mult
	save_data.required_exp = main_screen.required_exp
	
	save_data.active_skills = main_screen.active_skills
	save_data.max_skill_reroll_count = main_screen.max_skill_reroll_count
	save_data.skill_reroll_count = main_screen.skill_reroll_count

	
	save_data.love_level = main_screen.love_level
	save_data.car_level = main_screen.car_level
	save_data.job_level = main_screen.job_level
	save_data.home_level = main_screen.home_level
	
	save_data.health_modifier = main_screen.health_modifier
	save_data.excitement_modifier = main_screen.excitement_modifier
	save_data.sanity_modifier = main_screen.sanity_modifier
	save_data.reputation_modifier = main_screen.reputation_modifier
	
	#SETTING RELATED
	
	save_data.age = main_screen.today_age
	save_data.day = main_screen.today_day
	save_data.month = main_screen.today_month
	
	save_data.today_rework_day = main_screen.today_rework_day
	save_data.victory_day = main_screen.victory_day
	save_data.today_rework_week = main_screen.today_rework_week
	save_data.today_hour = main_screen.today_hour
	save_data.today_minute = main_screen.today_minute
	save_data.day_end_hour = main_screen.day_end_hour
	
	save_data.start_tick = main_screen.start_tick
	save_data.remaining_tick = main_screen.remaining_tick
	
	
	save_data.phase = main_screen.phase
	
	save_data.phase_2_onready = main_screen.phase_2_onready
	
	save_data.camera_pos = main_screen.main_camera.global_position
	
	
	#INFLATION RELATED
	
	save_data.age_effects_updated = main_screen.age_effects_updated
	save_data.inflation = main_screen.inflation
	save_data.all_stat_modifier = main_screen.all_stat_modifier
	
	
	#STOCKS RELATED
	var current_stock : stock
	var current_stock_numb = 0
	var dictionary_numb = 0
	
	for x in main_screen.all_stocks.size():
		print(current_stock_numb)
		current_stock = main_screen.all_stocks[current_stock_numb]
		
		save_data.stock_data[dictionary_numb] = {
		  "stock_id": current_stock.stock_id,
		  "rand_id": current_stock.rand_id,
		  "stock_day": current_stock.day,
		  "price_multiplier": current_stock.price_multiplier,
		  "stock_name": str(current_stock.full_name),
		  "symbol": str(current_stock.symbol),
		  "stock_color": str(current_stock.my_color),
		  "amount_bought": current_stock.amount_bought,
		  "shares": current_stock.shares,
		  "avg_cost": current_stock.avg_cost,
		  "equity": current_stock.equity,
		  "total_return": current_stock.total_return,
		  "owned_dur": current_stock.owned_dur,
		  "prev_close": current_stock.prev_close,
		  "last_save_day_index": current_stock.last_save_day_index,
		  "last_stock_data_dic_index": current_stock.last_stock_data_dic_index,
		  "sector": current_stock.my_sector,
		  "dividend": current_stock.dividend,
		  "mytrait": current_stock.mytrait,
		  "next_close": current_stock.next_close,
		  "paststandardclose": current_stock.paststandardclose,
		  "standardclose": current_stock.standardclose,
		  "base_volatility": current_stock.base_volatility
		
		  #"stock_data": 188.767502,
   		}
		
		dictionary_numb += 1
		current_stock_numb += 1
	
	save_data.stocktooltip_dic = main_screen.all_stocks[0].my_connected_button.stocktooltip_dic
	
	#SHOP RELATED
	
	save_data.bought_array = main_screen.bought_array
	save_data.has_won = main_screen.has_won
	
	#EVENTS RELATED
	
	save_data.last_mail_month = main_screen.last_mail_month
	
	var current_event = null
	var event_index = 0
	var dict_numb_event = 0
	
	save_data.events_data.clear()
	
	for x in main_screen.active_events.size():
		
		current_event = main_screen.active_events[event_index]
		
		if main_screen.phase == 2:
			save_data.events_data[dict_numb_event] = {
			  "event_id": current_event.event_id,
			  "duration": current_event.duration_turns+2,
			  "choice_numb": current_event.choice_numb,
			  "already_triggered": current_event.already_triggered,
			  "personal_var": current_event.personal_var
			#"stock_data": 188.767502,
	   		}
		else:
			save_data.events_data[dict_numb_event] = {
			  "event_id": current_event.event_id,
			  "duration": current_event.duration_turns+1,
			  "choice_numb": current_event.choice_numb,
			  "already_triggered": current_event.already_triggered,
			  "personal_var": current_event.personal_var
			#"stock_data": 188.767502,
	   		}
		
		dict_numb_event += 1
		event_index += 1
		
	save_data.new_year_event = main_screen.new_year_event
	
	
	#STATS
	save_data.trade_amount = main_screen.trade_amount
	save_data.trade_count = main_screen.trade_count
	
	#PROFILE PIC
	
	save_data.portrait_id = main_screen.portrait_id
	
	
	#TIME
	save_data.playtime_sec = main_screen.playtime_sec
	save_data.playtime_min = main_screen.playtime_min
	save_data.playtime_hr = main_screen.playtime_hr
	
	save_data.playtime_total = main_screen.playtime_total
	
		
	#LOAN
	

	save_data.loan_limit = main_screen.loan_limit
	save_data.loan_limit_mult = main_screen.loan_limit_mult
	
	save_data.loaned_amount = main_screen.loaned_amount
		
	save_data.on_loan = main_screen.on_loan
	
	save_data.loan_dur = main_screen.loan_dur
	save_data.loan_interest = main_screen.loan_interest
	save_data.applied_loan_interest = main_screen.applied_loan_interest
	
	
	#LEVERAGE RELATED

	save_data.leverage_rate = main_screen.leverage_rate
	save_data.leverage_level = main_screen.leverage_level
	
	#OBJ RELATED
	
	save_data.on_bonus = main_screen.on_bonus
	save_data.bonus_goal = main_screen.bonus_goal
	save_data.bonus_reward = main_screen.bonus_reward
	save_data.bonus_reward_mult = main_screen.bonus_reward_mult
	save_data.goal_reached = main_screen.goal_reached
	
	
	#EXTRA SKILL EVENT RELATED VARS

	save_data.shorts_enabled = main_screen.shorts_enabled
	save_data.sixth_sense_enabled = main_screen.sixth_sense_enabled
	save_data.sixth_sense_value = main_screen.sixth_sense_value
	save_data.rush_skill_enabled = main_screen.rush_skill_enabled
	save_data.second_wind_enabled = main_screen.second_wind_enabled
	save_data.second_wind_month = main_screen.second_wind_month
	save_data.second_wind_year = main_screen.second_wind_year
	save_data.second_wind_distance = main_screen.second_wind_distance
	
	
	save_data.skill_bullet_dodge_rate = main_screen.skill_bullet_dodge_rate
	save_data.insider_rate = main_screen.insider_rate
	save_data.crit_counter = main_screen.crit_counter
	save_data.luck = main_screen.luck
	save_data.discount_rate = main_screen.discount_rate
	save_data.max_stock_current = main_screen.max_stock_current
	save_data.expense = main_screen.expense
	save_data.income = main_screen.income
	save_data.daily_excitement_modifier = main_screen.daily_excitement_modifier
	save_data.buy_stock_sanity_modifier = main_screen.buy_stock_sanity_modifier
	save_data.buffed_count = main_screen.buffed_count
	save_data.remaining_full_charge_count = main_screen.remaining_full_charge_count

	
	save_data.insider_1_enabled = main_screen.insider_1_enabled
	save_data.skill_bullet_dodge_1_enabled = main_screen.skill_bullet_dodge_1_enabled
	
	
	
	
	save_data.track_ownership_dur = main_screen.track_ownership_dur
	save_data.specialist_enabled = main_screen.specialist_enabled
	save_data.stability_enabled = main_screen.stability_enabled
	
	save_data.dividend_mult = main_screen.dividend_mult
	save_data.income_mult = main_screen.income_mult
	
	save_data.add_income = main_screen.add_income
	
	save_data.skill_volatile = main_screen.skill_volatile
	save_data.skill_volatile_rate = main_screen.skill_volatile_rate

	save_data.consilience = main_screen.consilience
	
	save_data.time_slip_mult = main_screen.time_slip_mult
	
	save_data.objective_mult = main_screen.objective_mult
	
	
	save_data.profit_health_boost = main_screen.profit_health_boost
	save_data.profit_health_boost_month = main_screen.profit_health_boost_month
	save_data.profit_health_boost_year = main_screen.profit_health_boost_year
	
	save_data.profit_sanity_boost = main_screen.profit_sanity_boost
	save_data.profit_sanity_boost_month = main_screen.profit_sanity_boost_month
	save_data.profit_sanity_boost_year = main_screen.profit_sanity_boost_year
	
	save_data.profit_reputation_boost = main_screen.profit_reputation_boost
	save_data.profit_reputation_boost_month = main_screen.profit_reputation_boost_month
	save_data.profit_reputation_boost_year = main_screen.profit_reputation_boost_year
	
	save_data.profit_excitement_boost = main_screen.profit_excitement_boost
	save_data.profit_excitement_boost_month = main_screen.profit_excitement_boost_month
	save_data.profit_excitement_boost_year = main_screen.profit_excitement_boost_year

	save_data.profit_income_boost = main_screen.profit_income_boost
	save_data.profit_income_boost_month = main_screen.profit_income_boost_month
	save_data.profit_income_boost_year = main_screen.profit_income_boost_year

	
	
	#UPGRADES
	
	
	save_data.year_objective_amount = main_screen.year_objective_amount
	save_data.year_objective_percent = main_screen.year_objective_percent
	save_data.year_objective_reward = main_screen.year_objective_reward
	save_data.year_objective_penalty = main_screen.year_objective_penalty
	
	
	#UPGRADES
	
	
	save_data.sp = main_screen.sp
	
	save_data.loanlimit_lv = main_screen.loanlimit_lv
	save_data.loanlimit_lv = main_screen.loanlimit_lv
	
	save_data.reroll_lv = main_screen.reroll_lv
	save_data.reroll_lv_max = main_screen.reroll_lv_max
	
	
	save_data.health_lv = main_screen.health_lv
	save_data.health_lv_max = main_screen.health_lv_max
	
	save_data.sanity_lv = main_screen.sanity_lv
	save_data.sanity_lv_max = main_screen.sanity_lv_max
	
	save_data.reputation_lv = main_screen.reputation_lv
	save_data.reputation_lv_max = main_screen.reputation_lv_max
	
	save_data.excitement_lv = main_screen.excitement_lv
	save_data.excitement_lv_max = main_screen.excitement_lv_max
	
	save_data.luck_lv = main_screen.luck_lv
	save_data.luck_lv_max = main_screen.luck_lv_max
	
	save_data.income_lv = main_screen.income_lv
	save_data.income_lv_max = main_screen.income_lv_max
	
	save_data.deflation_lv = main_screen.deflation_lv
	save_data.deflation_lv_max = main_screen.deflation_lv_max

	save_data.charge_lv = main_screen.charge_lv
	save_data.charge_lv_max = main_screen.charge_lv_max
	
	
	#ROUND STAT
	save_data.base_max_card_count = main_screen.base_max_card_count
	save_data.max_card_count = main_screen.max_card_count
	save_data.bought_amount = main_screen.bought_amount
	save_data.game_just_started = main_screen.game_just_started
	save_data.base_remaining_sells = main_screen.base_remaining_sells
	save_data.base_remaining_discards = main_screen.base_remaining_discards
	save_data.start_balance = main_screen.start_balance
	save_data.total_assets = main_screen.total_assets
	save_data.gain_percent = main_screen.gain_percent
	save_data.remaining_sells = main_screen.remaining_sells
	save_data.remaining_discards = main_screen.remaining_discards
	save_data.phase_is_buy = main_screen.phase_is_buy
	save_data.remaining_rare_reroll = main_screen.remaining_rare_reroll
	save_data.card_modif_mult = main_screen.card_modif_mult
	save_data.card_modif_add = main_screen.card_modif_add
	
	#DAY END SHOP
	
	if main_screen.shop_loaded == true:
		save_data.shop_loaded = main_screen.shop_loaded
		if main_screen.end_day_shop != null:
			save_data.already_upgraded = main_screen.end_day_shop.already_upgraded
			save_data.shopindex1 = main_screen.end_day_shop.index1
			save_data.shopindex2 = main_screen.end_day_shop.index2
			save_data.shopindex3 = main_screen.end_day_shop.index3
			save_data.shopindex4 = main_screen.end_day_shop.index4
			save_data.shopindex5 = main_screen.end_day_shop.index5
			save_data.shopindex6 = main_screen.end_day_shop.index6
			
			save_data.shopindexp1 = main_screen.end_day_shop.indexp1
			save_data.shopindexp2 = main_screen.end_day_shop.indexp2
			save_data.shopindexp3 = main_screen.end_day_shop.indexp3
			
			save_data.shopindexevent = main_screen.end_day_shop.indexevent
			
			save_data.shopindup1 = main_screen.end_day_shop.upgrade_index1
			save_data.shopindup2 = main_screen.end_day_shop.upgrade_index2
			save_data.shopindup3 = main_screen.end_day_shop.upgrade_index3
			
			save_data.reroll_cost = main_screen.end_day_shop.reroll_cost
			
			if main_screen.end_day_shop.slot_p_1_button.disabled == true or main_screen.end_day_shop.confirm_event_button.disabled == true: 
				save_data.card_already_selected = true
			else:
				save_data.card_already_selected = false
			
			if main_screen.end_day_shop.real_shop.visible == true or main_screen.end_day_shop.passive_slot_1.visible == true:
				save_data.shop_path_selected = true
				save_data.card_path_selected = false
				if main_screen.end_day_shop.select_upgrade_card.mydictkey != null and main_screen.end_day_shop.select_upgrade_card.mydictkey != "":
					save_data.select_upgrade_card_dictkey = main_screen.end_day_shop.select_upgrade_card.mydictkey
				if main_screen.end_day_shop.select_upgrade_card.myindex != null:
					save_data.select_upgrade_myindex = main_screen.end_day_shop.select_upgrade_card.myindex
				if main_screen.end_day_shop.upgrade_selected_card_button.disabled == true:
					save_data.card_already_upgraded = true
				else:
					save_data.card_already_upgraded = false
			

			elif main_screen.end_day_shop.shop_slots.visible == true and main_screen.end_day_shop.removal_panel.visible == true:
				save_data.card_path_selected = true
				save_data.shop_path_selected = false
			
			else:
				save_data.card_path_selected = false
				save_data.shop_path_selected = false
			
			
			if main_screen.end_day_shop.passive_slot_1.visible == true and main_screen.end_day_shop.slot_p_1_button.disabled == false:
				save_data.passive_screen_open = true
	#TARGET
	
	save_data.week_due_debt = main_screen.week_due_debt
	
		
	#DECK
	save_data.full_deck = main_screen.full_deck

	save_data.current_remaining_deck = main_screen.full_deck
	var temper = main_screen.full_deck.duplicate()
	var deckindex= 0
	
	for x in main_screen.current_trash_deck.size():
		if temper.has(main_screen.current_trash_deck.keys()[deckindex]):
			temper.erase(main_screen.current_trash_deck.keys()[deckindex])
		deckindex += 1
		
	save_data.current_remaining_deck = temper	
	
	save_data.current_trash_deck = main_screen.current_trash_deck
	save_data.current_hand	= main_screen.current_hand
	
	#ACTIVE SKILLS
	save_data.character_skill_id = main_screen.character_skill_id
	#save_data.all_skill_buttons = main_screen.all_skill_buttons
	#save_data.all_skill_indexes = main_screen.all_skill_indexes
	
	var aa = 0
	for x in main_screen.queued_skills.get_child_count():
		var target = main_screen.queued_skills.get_child(aa)
		if target is MySkillButton:
			if target.myindex != null:
				save_data.all_skill_indexes += [target.myindex]
		
		aa += 1
	
	var dindex = 1
	for x in main_screen.all_skill_buttons.size() - 1:
		save_data.all_skill_dickeys += [main_screen.all_skill_buttons[dindex].mydictkey]
		dindex += 1
		
	save_data.skill_slot = main_screen.skill_slot

	var index = 0
	var current_skill_button : MySkillButton
	
	save_data.active_skills_data.clear()
	print("POST CLEAR")
	for x in main_screen.all_skill_buttons.size():
		current_skill_button = main_screen.all_skill_buttons[index]
		#print("save " + str(current_skill_button))
		
		save_data.active_skills_data[index] = {
			  "remaining_cd": current_skill_button.cooldown_progress_bar.value,
			  "remaining_trigger_time": current_skill_button.remaining_trigger_time,
			  "stack": current_skill_button.stack,
			  "level": current_skill_button.level,
			  "myindex": current_skill_button.myindex,
			  "id": current_skill_button.id
	   		}
			
		index += 1
		
	#PASSIVE SKILLS	
	save_data.all_passive_indexes = main_screen.all_passive_indexes
	save_data.passive_slot = main_screen.passive_slot
	#save_data.passive_data.clear()
	
	index = 0
	var current_passive_button : MyPassiveButton
	
	for x in main_screen.all_passive_buttons.size():
		current_passive_button = main_screen.all_passive_buttons[index]

		save_data.passive_data[index] = {
			  "stack": current_passive_button.stack,
			  "sellprice": current_passive_button.sellprice,

	   		}
			
		index += 1
	
	
	save_data.prev_event_index = main_screen.prev_event_index
	
	#PILL PERK
	
	save_data.all_perk_indexes = main_screen.all_perk_indexes
	save_data.max_perk = main_screen.max_perk
	save_data.all_pill_indexes = main_screen.all_pill_indexes
	save_data.max_pill = main_screen.max_pill
	save_data.perk_cd = main_screen.perk_cd
	save_data.next_perk_cd = main_screen.next_perk_cd
	
	#STOCK CHOICE
	save_data.div_min = main_screen.div_min
	save_data.div_max = main_screen.div_max
	save_data.color1 = main_screen.color1
	save_data.color2 = main_screen.color2
	save_data.color3 = main_screen.color3
	save_data.stock_choice_dic = main_screen.stock_choice_dic
	
	#ETC
	
	save_data.bonus = main_screen.bonus
	save_data.lev_stack = main_screen.lev_stack
	save_data.share_stack = main_screen.share_stack
	save_data.tokens = main_screen.tokens
	save_data.base_token_reward = main_screen.base_token_reward
	save_data.base_lev_stack = main_screen.base_lev_stack
	save_data.base_share_stack = main_screen.base_share_stack
	save_data.last_used_skill = main_screen.last_used_skill
	save_data.start_reroll_cost = main_screen.start_reroll_cost
	save_data.rare_reroll_cost = main_screen.rare_reroll_cost
	
	save_data.rare_shop_chance = main_screen.rare_shop_chance
	save_data.base_hand_modify_cost = main_screen.base_hand_modify_cost
	save_data.hand_modify_cost = main_screen.hand_modify_cost
	
	save_data.negative_buy_limit = main_screen.negative_buy_limit
	save_data.short_sell_is = main_screen.short_sell_is
	save_data.short_sell_lev = main_screen.short_sell_lev
	
	save_data.card_removal_cost = main_screen.card_removal_cost
	save_data.card_upgrade_cost = main_screen.card_upgrade_cost
	save_data.perk_buy_cost = main_screen.perk_buy_cost
	
	save_data.min_cards_for_combo = main_screen.min_cards_for_combo
	

	if DirAccess.dir_exists_absolute("user://save" + str(current_save_num)) == false:
		DirAccess.make_dir_absolute("user://save" + str(current_save_num))
	
	ResourceSaver.save(save_data, "user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres")	
	


func load_game():
	if FileAccess.file_exists("user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres"):
		var save_data : SaveLoader = SafeResourceLoader.load("user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres") as SaveLoader
		
		
		if save_data == null:
			print("error - no save but trying to load")
		
		
		
		
		#VARIABLES TO LOAD
		main_screen.saveload_finished = false
		main_screen.start_day_button.visible = false
		main_screen.color_rect.visible = false
		
		
		main_screen.tutorial_enabled = save_data.tutorial_enabled
		main_screen.difficulty = save_data.difficulty
		
		#BALANCE RELATED
		if save_data.balance != null:
			main_screen.balance = save_data.balance
			
		if save_data.total_value != null:
			main_screen.total_value = save_data.total_value
			main_screen.prev_total_value = save_data.prev_total_value
			main_screen.phase_start_value = save_data.phase_start_value
			main_screen.today_value_change = save_data.today_value_change
			
		
		#PLAYER RELATED
		if save_data.health != null:
			main_screen.health = save_data.health
			main_screen.sanity = save_data.sanity
			main_screen.reputation = save_data.reputation
			main_screen.excitement = save_data.excitement
			
			main_screen.max_health = save_data.max_health
			main_screen.max_sanity = save_data.max_sanity
			main_screen.max_reputation = save_data.max_reputation
			main_screen.max_excitement = save_data.max_excitement	
			
			
		if save_data.level != null:
			main_screen.level = save_data.level
			main_screen.experience = save_data.experience
			main_screen.experience_mult = save_data.experience_mult
			main_screen.required_exp = save_data.required_exp	
			
		if save_data.active_skills != null:
			if save_data.active_skills.size() > 0:
				var array_index = 0
				for x in save_data.active_skills.size():
					main_screen.loadup_skill(save_data.active_skills[array_index])
					array_index += 1
		
		main_screen.max_skill_reroll_count = save_data.max_skill_reroll_count
		main_screen.skill_reroll_count = save_data.skill_reroll_count
		
		
		if save_data.love_level != null:
			main_screen.love_level = save_data.love_level
			main_screen.car_level = save_data.car_level
			main_screen.job_level = save_data.job_level
			main_screen.home_level = save_data.home_level
			
			main_screen.health_modifier = save_data.health_modifier
			main_screen.excitement_modifier = save_data.excitement_modifier
			main_screen.sanity_modifier = save_data.sanity_modifier
			main_screen.reputation_modifier = save_data.reputation_modifier
		
		
		#SETTINGS RELATED
		
		if save_data.age != null:
			main_screen.today_age = save_data.age
		if save_data.day != null:
			main_screen.today_day = save_data.day
		if save_data.month != null:
			main_screen.today_month = save_data.month	
		
		main_screen.today_rework_day = save_data.today_rework_day
		main_screen.victory_day = save_data.victory_day
		main_screen.today_rework_week = save_data.today_rework_week
		main_screen.today_hour = save_data.today_hour
		main_screen.today_minute = save_data.today_minute
		main_screen.day_end_hour = save_data.day_end_hour
		
		main_screen.start_tick = save_data.start_tick
		main_screen.remaining_tick = save_data.remaining_tick
		
		if main_screen.day_end_hour == main_screen.today_hour and save_data.shop_loaded == false:
			main_screen.start_day_button.visible = false
			main_screen.end_day_button.visible = true
		
		if save_data.camera_pos != null:
			main_screen.main_camera.global_position = save_data.camera_pos
		
		
		main_screen.age_effects_updated = save_data.age_effects_updated
		
		
		if save_data.phase != null:
			main_screen.phase = save_data.phase
		
		main_screen.phase_2_onready = save_data.phase_2_onready
		
		if main_screen.phase == 1 and main_screen.phase_2_onready == true:
			main_screen.play_button.visible = false
			main_screen.stop_button.visible = false
			main_screen.play_stop_frame.visible = false
			main_screen.next_phase_button.visible = true
			main_screen.phase_2_onready = true
		
		
		#INFLATION RELATED
		
		
		main_screen.inflation = save_data.inflation
		main_screen.all_stat_modifier = save_data.all_stat_modifier
	
		
		
		#STOCKS RELATED
		var current_stock : stock
		var current_stock_numb = 0
		var dictionary_numb = 0
		
		if save_data.stock_data.size() != 0:
			
			for x in save_data.stock_data.size():
		
				
				print(save_data.stock_data[dictionary_numb]["stock_name"])
				
				main_screen.add_new_stock(save_data.stock_data[dictionary_numb]["rand_id"], save_data.stock_data[dictionary_numb]["stock_name"], save_data.stock_data[dictionary_numb]["stock_color"], (save_data.stock_data[dictionary_numb]["stock_day"])-1, save_data.stock_data[dictionary_numb]["price_multiplier"])
				
				main_screen.new_stock.gen_finished = true
				main_screen.new_stock.new_stock_save = load("user://save" + str(SaveNum.save_number) + "/" + str(main_screen.new_stock.rand_id) + ".tres")
				main_screen.new_stock.symbol = save_data.stock_data[dictionary_numb]["symbol"]
				
				#main_screen.new_stock.price_multiplier = save_data.stock_data[dictionary_numb]["price_multiplier"]
				main_screen.new_stock.prev_close = save_data.stock_data[dictionary_numb]["prev_close"]
				main_screen.new_stock.last_save_day_index = save_data.stock_data[dictionary_numb]["last_save_day_index"]
				main_screen.new_stock.last_stock_data_dic_index = save_data.stock_data[dictionary_numb]["last_stock_data_dic_index"]
				#main_screen.new_stock.chart_gen_rand_mult = save_data.stock_data[dictionary_numb]["chart_gen_rand_mult"]
				
				main_screen.new_stock.shares = save_data.stock_data[dictionary_numb]["shares"]
				main_screen.new_stock.equity = save_data.stock_data[dictionary_numb]["equity"]
				print("EQUITY" + str(save_data.stock_data[dictionary_numb]["equity"]))
				main_screen.new_stock.avg_cost = save_data.stock_data[dictionary_numb]["avg_cost"]
				main_screen.new_stock.total_return = save_data.stock_data[dictionary_numb]["total_return"]
				main_screen.new_stock.owned_dur = save_data.stock_data[dictionary_numb]["owned_dur"]
				
				main_screen.new_stock.my_sector = save_data.stock_data[dictionary_numb]["sector"]
				main_screen.new_stock.dividend = save_data.stock_data[dictionary_numb]["dividend"]
				
				main_screen.new_stock.mytrait = save_data.stock_data[dictionary_numb]["mytrait"]

				main_screen.new_stock.next_close = save_data.stock_data[dictionary_numb]["next_close"]
				main_screen.new_stock.paststandardclose = save_data.stock_data[dictionary_numb]["paststandardclose"]
				main_screen.new_stock.standardclose = save_data.stock_data[dictionary_numb]["standardclose"]
				main_screen.new_stock.base_volatility = save_data.stock_data[dictionary_numb]["base_volatility"]
				
				
				#main_screen.new_stock.gen_next_price_data()
				
				if save_data.stock_data[dictionary_numb]["amount_bought"] != 0:
					main_screen.buy_stock(main_screen.new_stock, save_data.stock_data[dictionary_numb]["amount_bought"])
					print(main_screen.new_stock.amount_bought)
				
				
				
				
				
				print(main_screen.new_stock.day)
				
				
				dictionary_numb += 1
				
				main_screen.refresh_visible_stocks()
		
		var tooltipindex = 0
		for x in save_data.stocktooltip_dic.size():
			while save_data.stocktooltip_dic.has(tooltipindex) == false:
				tooltipindex += 1
			main_screen.all_stocks[0].my_connected_button.add_tooltip_text(save_data.stocktooltip_dic[tooltipindex]["title"], save_data.stocktooltip_dic[tooltipindex]["desc"], save_data.stocktooltip_dic[tooltipindex]["duration"])	
			tooltipindex += 1
			
		#SHOP RELATED
	
		main_screen.bought_array = save_data.bought_array
		save_data.has_won = main_screen.has_won
		
		#EVENTS RELATED
		main_screen.last_mail_month = save_data.last_mail_month
		main_screen.new_year_event = save_data.new_year_event
		if save_data.events_data.size() != 0:
			var event_index = 0
			var events_dict_numb = 0
			
			for x in save_data.events_data.size():
				
				main_screen.load_new_event(save_data.events_data[events_dict_numb]["event_id"], save_data.events_data[events_dict_numb]["event_id"], save_data.events_data[events_dict_numb]["choice_numb"], save_data.events_data[events_dict_numb]["duration"],save_data.events_data[events_dict_numb]["already_triggered"],save_data.events_data[events_dict_numb]["personal_var"])

				
				
				events_dict_numb += 1
				event_index += 1
		
		#STATS RELATED
		main_screen.trade_amount = save_data.trade_amount
		main_screen.trade_count = save_data.trade_count
			
		
		#PORTRAIT RELATED
		
		main_screen.portrait_id = save_data.portrait_id
		main_screen.profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(save_data.portrait_id) + ".png")
		
		
		#TIME RELATED
		
		main_screen.playtime_sec = save_data.playtime_sec
		main_screen.playtime_min = save_data.playtime_min
		main_screen.playtime_hr = save_data.playtime_hr
		
		main_screen.playtime_total = save_data.playtime_total
		
		
		#LOAN
	

		main_screen.loan_limit = save_data.loan_limit
		main_screen.loan_limit_mult = save_data.loan_limit_mult
		
		
		
		main_screen.on_loan = save_data.on_loan
		
		if main_screen.phase == 2:
			main_screen.loaned_amount = save_data.loaned_amount - (save_data.applied_loan_interest)
			main_screen.loan_dur = save_data.loan_dur - 1

		
		
		main_screen.loan_interest = save_data.loan_interest
		main_screen.applied_loan_interest = save_data.applied_loan_interest
		
		
		#LEVERAGE RELATED

		main_screen.leverage_rate = save_data.leverage_rate
		main_screen.leverage_level = save_data.leverage_level
	
		
		#OBJ RELATED
		
		main_screen.on_bonus = save_data.on_bonus
		main_screen.bonus_goal = save_data.bonus_goal
		main_screen.bonus_reward = save_data.bonus_reward
		main_screen.bonus_reward_mult = save_data.bonus_reward_mult
		main_screen.goal_reached = save_data.goal_reached
		
		
		#EXTRA SKILL EVENT RELATED VARS
		
		main_screen.shorts_enabled = save_data.shorts_enabled
		main_screen.sixth_sense_enabled = save_data.sixth_sense_enabled
		main_screen.sixth_sense_value = save_data.sixth_sense_value
		main_screen.rush_skill_enabled = save_data.rush_skill_enabled
		main_screen.second_wind_enabled = save_data.second_wind_enabled
		main_screen.second_wind_month = save_data.second_wind_month
		main_screen.second_wind_year = save_data.second_wind_year
		main_screen.second_wind_distance = save_data.second_wind_distance
		

		main_screen.skill_bullet_dodge_rate = save_data.skill_bullet_dodge_rate
		main_screen.insider_rate = save_data.insider_rate
		
		main_screen.luck = save_data.luck
		main_screen.discount_rate = save_data.discount_rate
	
		main_screen.max_stock_current = save_data.max_stock_current
		main_screen.expense = save_data.expense
		main_screen.income = save_data.income
		main_screen.daily_excitement_modifier = save_data.daily_excitement_modifier
		main_screen.buy_stock_sanity_modifier = save_data.buy_stock_sanity_modifier
		main_screen.buffed_count = save_data.buffed_count
		main_screen.crit_counter = save_data.crit_counter
		main_screen.insider_1_enabled = save_data.insider_1_enabled
		main_screen.skill_bullet_dodge_1_enabled = save_data.skill_bullet_dodge_1_enabled
		
		main_screen.remaining_full_charge_count = save_data.remaining_full_charge_count
		
		main_screen.track_ownership_dur = save_data.track_ownership_dur
		main_screen.specialist_enabled = save_data.specialist_enabled
		main_screen.stability_enabled = save_data.stability_enabled
		
		main_screen.dividend_mult = save_data.dividend_mult
		main_screen.income_mult = save_data.income_mult
		
		main_screen.add_income = save_data.add_income
		
		main_screen.skill_volatile = save_data.skill_volatile
		main_screen.skill_volatile_rate = save_data.skill_volatile_rate

		main_screen.consilience = save_data.consilience
		
		main_screen.time_slip_mult = save_data.time_slip_mult
		
		main_screen.objective_mult = save_data.objective_mult
		
		
		main_screen.profit_health_boost = save_data.profit_health_boost
		main_screen.profit_health_boost_month = save_data.profit_health_boost_month
		main_screen.profit_health_boost_year = save_data.profit_health_boost_year
		
		main_screen.profit_sanity_boost = save_data.profit_sanity_boost
		main_screen.profit_sanity_boost_month = save_data.profit_sanity_boost_month
		main_screen.profit_sanity_boost_year = save_data.profit_sanity_boost_year
		
		main_screen.profit_reputation_boost = save_data.profit_reputation_boost
		main_screen.profit_reputation_boost_month = save_data.profit_reputation_boost_month
		main_screen.profit_reputation_boost_year = save_data.profit_reputation_boost_year
		
		main_screen.profit_excitement_boost = save_data.profit_excitement_boost
		main_screen.profit_excitement_boost_month = save_data.profit_excitement_boost_month
		main_screen.profit_excitement_boost_year = save_data.profit_excitement_boost_year

		main_screen.profit_income_boost = save_data.profit_income_boost
		main_screen.profit_income_boost_month = save_data.profit_income_boost_month
		main_screen.profit_income_boost_year = save_data.profit_income_boost_year


		#OBJECTIVE
		main_screen.year_objective_amount = save_data.year_objective_amount
		main_screen.year_objective_percent = save_data.year_objective_percent
		main_screen.year_objective_reward = save_data.year_objective_reward
		main_screen.year_objective_penalty = save_data.year_objective_penalty
	
		
		#UPGRADES
		
		main_screen.sp = save_data.sp
		
		main_screen.loanlimit_lv = save_data.loanlimit_lv
		main_screen.loanlimit_lv = save_data.loanlimit_lv
		
		main_screen.reroll_lv = save_data.reroll_lv
		main_screen.reroll_lv_max = save_data.reroll_lv_max
		
		main_screen.health_lv = save_data.health_lv
		main_screen.health_lv_max = save_data.health_lv_max
		
		main_screen.sanity_lv = save_data.sanity_lv
		main_screen.sanity_lv_max = save_data.sanity_lv_max
		
		main_screen.reputation_lv = save_data.reputation_lv
		main_screen.reputation_lv_max = save_data.reputation_lv_max
		
		main_screen.excitement_lv = save_data.excitement_lv
		main_screen.excitement_lv_max = save_data.excitement_lv_max
		
		main_screen.luck_lv = save_data.luck_lv
		main_screen.luck_lv_max = save_data.luck_lv_max
		
		main_screen.income_lv = save_data.income_lv
		main_screen.income_lv_max = save_data.income_lv_max
		
		main_screen.deflation_lv = save_data.deflation_lv
		main_screen.deflation_lv_max = save_data.deflation_lv_max

		main_screen.charge_lv = save_data.charge_lv
		main_screen.charge_lv_max = save_data.charge_lv_max
		
		
		
				
		#TARGET
		main_screen.week_due_debt = save_data.week_due_debt
		
		
		#DECK
		main_screen.full_deck = save_data.full_deck
		main_screen.current_remaining_deck = save_data.current_remaining_deck
		if main_screen.current_remaining_deck.size() > 0:
			main_screen.remaining_cards_button.disabled = false
			
		main_screen.current_trash_deck = save_data.current_trash_deck
		if main_screen.current_trash_deck.size() > 0:
			main_screen.discard_cards_button.disabled = false 
			
		main_screen.current_hand = save_data.current_hand
		
			
		#ACTIVE SKILLS
		main_screen.character_skill_id = save_data.character_skill_id
		main_screen.skill_slot = save_data.skill_slot
		
		var xx = 1
		var current_skill_button : MySkillButton

		#CHARACTER SKILL
		main_screen.add_character_skill_button()
		
		current_skill_button = main_screen.all_skill_buttons[0]
			
		if save_data.active_skills_data[0]["remaining_cd"] > 0:
			current_skill_button.cooldown_progress_bar.value = save_data.active_skills_data[0]["remaining_cd"]
			current_skill_button.cooldown_display.text = "[center]" + str(current_skill_button.cooldown_progress_bar.value)
			current_skill_button.cooldown_progress_bar.visible = true
			
		if save_data.active_skills_data[0]["remaining_trigger_time"] > 0:
			current_skill_button.button_pressed = true
			current_skill_button.remaining_trigger_time = save_data.active_skills_data[0]["remaining_trigger_time"]
			current_skill_button.cooldown_progress_bar.visible = false
			current_skill_button.skill_shine.visible = true
		current_skill_button.stack = save_data.active_skills_data[0]["stack"]
		current_skill_button.level = save_data.active_skills_data[0]["level"]
		
		#ALL ACTIVE SKILLS
		var idnsf = 0
		for x in save_data.all_skill_indexes.size():
			main_screen.add_new_skill_button(save_data.all_skill_dickeys[idnsf])
			current_skill_button = main_screen.all_skill_buttons[xx]

			current_skill_button.stack = save_data.active_skills_data[xx]["stack"]
			current_skill_button.level = save_data.active_skills_data[xx]["level"]
			
			idnsf += 1
			xx += 1
		
		
		#PASSIVE SKILLS	
		main_screen.passive_slot = save_data.passive_slot
		xx = 0
		var current_passive_button : MyPassiveButton
		for x in save_data.all_passive_indexes.size():
			main_screen.add_new_passive_button(save_data.all_passive_indexes[xx], false)
			current_passive_button = main_screen.all_passive_buttons[xx]
			
			current_passive_button.stack = save_data.passive_data[xx]["stack"]
			current_passive_button.stack = save_data.passive_data[xx]["sellprice"]
			
			#var curstack = save_data.passive_data[xx]["stack"]
			
			current_passive_button.stack = save_data.passive_data[xx]["stack"]

			xx += 1
		
		main_screen.prev_event_index = save_data.prev_event_index
		
		#PILL PERK
	
		main_screen.max_perk = save_data.max_perk
		main_screen.max_pill = save_data.max_pill
		main_screen.perk_cd = save_data.perk_cd
		main_screen.next_perk_cd = save_data.next_perk_cd


		var pix = 0
		for x in save_data.all_perk_indexes.size():
			main_screen.add_new_perk(save_data.all_perk_indexes[pix])
			pix += 1
		pix = 0
		for x in save_data.all_pill_indexes.size():
			main_screen.add_new_pill(save_data.all_pill_indexes[pix])
			pix += 1
			
		#STOCK CHOICE
		main_screen.div_min = save_data.div_min
		main_screen.div_max = save_data.div_max
		main_screen.color1 = save_data.color1
		main_screen.color2 = save_data.color2
		main_screen.color3 = save_data.color3
		main_screen.stock_choice_dic = save_data.stock_choice_dic
		
		#ROUND DATA
		main_screen.base_max_card_count = save_data.base_max_card_count
		main_screen.max_card_count = save_data.max_card_count
		main_screen.bought_amount = save_data.bought_amount
		main_screen.game_just_started = save_data.game_just_started
		main_screen.base_remaining_sells = save_data.base_remaining_sells
		main_screen.base_remaining_discards = save_data.base_remaining_discards
		main_screen.start_balance = save_data.start_balance
		main_screen.total_assets = save_data.total_assets
		main_screen.gain_percent = save_data.gain_percent
		main_screen.remaining_sells = save_data.remaining_sells
		main_screen.remaining_discards = save_data.remaining_discards
		main_screen.phase_is_buy = save_data.phase_is_buy
		main_screen.remaining_rare_reroll = save_data.remaining_rare_reroll
		main_screen.card_modif_mult = save_data.card_modif_mult
		main_screen.card_modif_add = save_data.card_modif_add
		
		#DAY END SHOP
		main_screen.shop_loaded = save_data.shop_loaded
		if save_data.shop_loaded == true:
			main_screen.start_day_button.visible = true
			main_screen.remaining_rare_reroll += 1
			#item 0 to be deleted
			if save_data.shopindex1 != 0:
				main_screen.load_day_end_shop(save_data.shopindex1, save_data.shopindex2, save_data.shopindex3, save_data.shopindex4, save_data.shopindex5, save_data.shopindex6, save_data.shopindexp1, save_data.shopindexp2, save_data.shopindexp3, save_data.shopindup1, save_data.shopindup2, save_data.shopindup3, save_data.shopindexevent)
			else:
				main_screen.load_day_end_shop()
			
			main_screen.end_day_shop.already_upgraded = save_data.already_upgraded
			
			
			if save_data.shop_path_selected == true:

				
				if save_data.select_upgrade_card_dictkey != null:
					if main_screen.full_deck.keys().has(save_data.select_upgrade_card_dictkey):
						main_screen.end_day_shop.select_upgrade_card.mydictkey = save_data.select_upgrade_card_dictkey
				
				
				if save_data.passive_screen_open == true:
					main_screen.end_day_shop.show_passive_selection_screen()
				else:
					main_screen.end_day_shop._on_enter_shop_button_pressed()
				
			elif save_data.card_path_selected == true:
				main_screen.end_day_shop._on_new_cards_button_pressed()
			
			else:
				if (main_screen.today_rework_day-1)%5 != 0:
					main_screen.end_day_shop.shop_slots.visible = false
					main_screen.end_day_shop.shop_choice.visible = true
					main_screen.end_day_shop.mainscreen.start_day_button.disabled = true
					main_screen.end_day_shop.real_shop.visible = false
				
			if main_screen.end_day_shop.real_shop.visible == true:
				#save_data.shop_path_selected = true
				if save_data.select_upgrade_card_dictkey != null and save_data.select_upgrade_card_dictkey != "":
					main_screen.end_day_shop.select_upgrade_card.mydictkey = save_data.select_upgrade_card_dictkey
					if main_screen.full_deck.keys().has(save_data.select_upgrade_card_dictkey):
						main_screen.end_day_shop.select_upgrade_card.stack = main_screen.full_deck[save_data.select_upgrade_card_dictkey]["stack"]
						main_screen.end_day_shop.select_upgrade_card.level = main_screen.full_deck[save_data.select_upgrade_card_dictkey]["level"]
						
						
				if save_data.select_upgrade_myindex != null and save_data.select_upgrade_myindex != 0:
					main_screen.end_day_shop.select_upgrade_card.myindex = save_data.select_upgrade_myindex
					main_screen.end_day_shop.select_upgrade_card.setup_button()
				
				if save_data.card_already_upgraded == true:
					main_screen.end_day_shop.select_upgrade_card.disabled = true
					main_screen.end_day_shop.upgrade_selected_card_button.disabled = true
					main_screen.end_day_shop.remove_selected_card_button.disabled = true
					
			if save_data.card_already_selected == true:
				main_screen.end_day_shop.slot_1_button.disabled = true
				main_screen.end_day_shop.slot_2_button.disabled = true
				main_screen.end_day_shop.slot_3_button.disabled = true
				main_screen.end_day_shop.slot_4_button.disabled = true
				main_screen.end_day_shop.slot_5_button.disabled = true
				main_screen.end_day_shop.slot_6_button.disabled = true
				
				main_screen.end_day_shop.slot_p_1_button.disabled = true
				main_screen.end_day_shop.slot_p_2_button.disabled = true
				main_screen.end_day_shop.slot_p_3_button.disabled = true
				
				main_screen.end_day_shop.reroll_shop_button.disabled = true
				
				main_screen.end_day_shop.confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
				main_screen.end_day_shop.confirm_shine.visible = false
				main_screen.end_day_shop.confirm_button.disabled = true
				
			
				main_screen.end_day_shop.buy_perk_button.disabled = true
				main_screen.end_day_shop.shop_perk_buy_panel.modulate = Color.DARK_GRAY
			
				main_screen.end_day_shop.confirm_event_button.disabled = true
				main_screen.end_day_shop.reroll_event_button.disabled = true
				main_screen.end_day_shop.slot_event_texture.modulate = Color.hex(0xffffff7f)
				
				main_screen.start_day_button.disabled = false
				
			else:
				main_screen.end_day_shop.confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
				main_screen.end_day_shop.confirm_shine.visible = false
				main_screen.end_day_shop.confirm_button.disabled = true
			
			
			
			
			main_screen.end_day_shop.reroll_cost = save_data.reroll_cost
			
			
		else:
			main_screen.start_day_button.visible = false
			main_screen.buy_queued_button.disabled = false
			main_screen.discard_queued_button.disabled = false
			main_screen.skip_round_button.disabled = false
			
			main_screen.hand_mode_norm = true
			main_screen.move_mode_button.disabled = false
			main_screen.remove_mode_button.disabled = false
		
		#ETC
		main_screen.lev_stack = save_data.lev_stack
		main_screen.share_stack = save_data.share_stack
		main_screen.tokens = save_data.tokens
		main_screen.base_token_reward = save_data.base_token_reward
		main_screen.base_lev_stack = save_data.base_lev_stack
		main_screen.base_share_stack = save_data.base_share_stack
		main_screen.last_used_skill = save_data.last_used_skill
		main_screen.start_reroll_cost = save_data.start_reroll_cost
		main_screen.rare_reroll_cost = save_data.rare_reroll_cost
		
		main_screen.rare_shop_chance = save_data.rare_shop_chance
		main_screen.base_hand_modify_cost = save_data.base_hand_modify_cost
		main_screen.hand_modify_cost = save_data.hand_modify_cost
		main_screen.negative_buy_limit = save_data.negative_buy_limit
			
		main_screen.short_sell_is = save_data.short_sell_is
		main_screen.short_sell_lev = save_data.short_sell_lev
		
		main_screen.card_removal_cost = save_data.card_removal_cost
		main_screen.card_upgrade_cost = save_data.card_upgrade_cost
		main_screen.perk_buy_cost = save_data.perk_buy_cost
		
		main_screen.min_cards_for_combo = save_data.min_cards_for_combo
		
		if save_data.shop_loaded == true:
			main_screen.end_day_shop.card_upgrade_cost_text.text = "[center]" + str(save_data.card_upgrade_cost) + " TOKENS"
			main_screen.end_day_shop.card_remove_cost_text.text =  "[center]" + str(save_data.card_removal_cost) + " TOKENS"
			main_screen.end_day_shop.perk_price_text.text = "[center]" + str(main_screen.perk_buy_cost) + " TOKENS"


		
		
		main_screen.stock_list.visible = true
		
	else:
		
		main_screen.portrait_id = SaveNum.new_prof_pic
		main_screen.profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(SaveNum.new_prof_pic) + ".png")
		
		main_screen.tutorial_enabled = SaveNum.tutorial_enabled
		main_screen.difficulty = SaveNum.difficulty
		
		main_screen.add_new_stock()
		
		main_screen.refresh_visible_stocks()
	
	
	
	main_screen.saveload_finished = true
	
#RAN ON GAME LOAD
#DEDUCT IN-GAME VARIABLES, AND ADD THEM WHEN LEAVING

func load_global():
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		global_save_data = global_save.new()
	else:
		global_save_data = load("user://savegame0.tres") as global_save
	
	global_save_data.trade_count -= main_screen.trade_count
	global_save_data.trade_amount -= main_screen.trade_amount
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")	



func save_global():
	
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.tres") == false:
		global_save_data = global_save.new()
	else:
		global_save_data = load("user://savegame0.tres") as global_save
	
	#VARIABLES TO SAVE
	global_save_data.trade_count = main_screen.trade_count
	global_save_data.trade_amount = main_screen.trade_amount
	
	ResourceSaver.save(global_save_data, "user://savegame0.tres")
