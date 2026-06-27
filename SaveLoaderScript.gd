extends Node

class_name  sl

@export var main_screen: main

var current_save_num = SaveNum.save_number


func save_game():
	var save_data : SaveLoader = SaveLoader.new()
	
	
	save_data.tutorial_enabled = main_screen.tutorial_enabled
	save_data.difficulty = main_screen.difficulty
	
	#ALT STARTS
	save_data.alt_start_current_step = main_screen.alt_start_current_step
	
	
	#VARIABLES TO SAVE
	
	#BALANCE RELATED
	if main_screen.balance != INF and main_screen.balance < pow(10,308) and main_screen.balance != NAN:
		save_data.balance = main_screen.balance
	else:
		save_data.balance = INF
		
	save_data.total_value = main_screen.total_value
	save_data.prev_total_value = main_screen.prev_total_value
	save_data.phase_start_value = main_screen.phase_start_value
	
#	if main_screen.today_value_change != INF and main_screen.today_value_change != NAN:
#		save_data.today_value_change = main_screen.today_value_change
#	else:
	save_data.today_value_change = 0
	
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
	#save_data.victory_day = main_screen.victory_day
	save_data.victory_day = 0
	save_data.today_rework_week = main_screen.today_rework_week
	save_data.today_hour = main_screen.today_hour
	save_data.today_minute = main_screen.today_minute
	save_data.day_end_hour = main_screen.day_end_hour
	
	save_data.start_tick = main_screen.start_tick
	save_data.remaining_tick = main_screen.remaining_tick
	
	
	save_data.phase = main_screen.phase
	
	save_data.phase_2_onready = main_screen.phase_2_onready
	
	save_data.camera_pos = main_screen.main_camera.global_position
	
	save_data.total_play_time = main_screen.total_play_time
	
	
	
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
		
		var saveequity : float = 0
		if current_stock.equity != INF and current_stock.equity < pow(10,308) and current_stock.equity != NAN:
			saveequity = current_stock.equity
		else:
			saveequity = 0
		
		
		var savetreturn : float = 0
		if current_stock.total_return != INF and current_stock.total_return < pow(10,308) and current_stock.total_return != NAN:
			savetreturn = current_stock.total_return
		else:
			savetreturn = 0
		
		var savenclose : float = 0
		if current_stock.next_close != INF and current_stock.next_close < pow(10,308) and current_stock.next_close != NAN:
			savenclose = current_stock.next_close
		else:
			savenclose = pow(10, 307)
			
		var savesclose : float = 0
		if current_stock.standardclose != INF and current_stock.standardclose < pow(10,308) and current_stock.standardclose != NAN:
			savesclose = current_stock.standardclose
		else:
			savesclose = pow(10, 307)
		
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
		  "equity": saveequity,
		  "total_return": savetreturn,
		  "owned_dur": current_stock.owned_dur,
		  "prev_close": current_stock.prev_close,
		  "last_save_day_index": current_stock.last_save_day_index,
		  "last_stock_data_dic_index": current_stock.last_stock_data_dic_index,
		  "sector": current_stock.my_sector,
		  "dividend": current_stock.dividend,
		  "mytrait": current_stock.mytrait,
		  "next_close": savenclose,
		  "paststandardclose": current_stock.paststandardclose,
		  "standardclose": savesclose,
		  "base_volatility": current_stock.base_volatility
		
		  #"stock_data": 188.767502,
   		}
		
		dictionary_numb += 1
		current_stock_numb += 1
	
	save_data.alt_data = main_screen.alt_data
	save_data.stocktooltip_dic = main_screen.all_stocks[0].my_connected_button.stocktooltip_dic
	
	#SHOP RELATED
	
	save_data.bought_array = main_screen.bought_array
	
	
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
	#save_data.bought_amount = main_screen.bought_amount
	
	if main_screen.bought_amount != INF and main_screen.bought_amount < pow(10,308) and main_screen.bought_amount != NAN:
		save_data.bought_amount = main_screen.bought_amount
	else:
		save_data.bought_amount = 0
		
	save_data.game_just_started = main_screen.game_just_started
	save_data.base_remaining_sells = main_screen.base_remaining_sells
	save_data.base_remaining_discards = main_screen.base_remaining_discards
	save_data.start_balance = main_screen.start_balance
	#save_data.total_assets = main_screen.total_assets
	
	if main_screen.total_assets != INF and main_screen.total_assets < pow(10,308) and main_screen.total_assets != NAN:
		save_data.total_assets = main_screen.total_assets
	else:
		save_data.total_assets = 0
		
	
#	save_data.gain_percent = main_screen.gain_percent
#
	if main_screen.gain_percent != INF and main_screen.gain_percent < pow(10,308) and main_screen.gain_percent != NAN:
		save_data.gain_percent = main_screen.gain_percent
	else:
		save_data.gain_percent = 0
		
	
	
	
	save_data.remaining_sells = main_screen.remaining_sells
	save_data.remaining_discards = main_screen.remaining_discards
	save_data.phase_is_buy = main_screen.phase_is_buy
	save_data.remaining_rare_reroll = main_screen.remaining_rare_reroll
	save_data.card_modif_mult = main_screen.card_modif_mult
	save_data.card_modif_add = main_screen.card_modif_add
	save_data.card_modif_temp = main_screen.card_modif_temp
	
	#DAY END SHOP
	save_data.start_pool = main_screen.start_pool
	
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
			save_data.posi_birdcard = main_screen.end_day_shop.posi_birdcard
			save_data.nega_birdcard = main_screen.end_day_shop.nega_birdcard
			save_data.shop_perk_cursed = main_screen.end_day_shop.perk_cursed
			
			save_data.shoppillindex1 = main_screen.end_day_shop.indexpill1
			save_data.shoppillindex2 = main_screen.end_day_shop.indexpill2
			
			save_data.pill1_already_selected = main_screen.end_day_shop.pill_button_1.disabled
			save_data.pill2_already_selected = main_screen.end_day_shop.pill_button_2.disabled
			
			save_data.perk1_already_selected = main_screen.end_day_shop.slot_p_1_button.disabled
			save_data.perk2_already_selected = main_screen.end_day_shop.slot_p_2_button.disabled
			
			
			save_data.shopindexp1 = main_screen.end_day_shop.indexp1
			save_data.shopindexp2 = main_screen.end_day_shop.indexp2
			save_data.shopindexp3 = main_screen.end_day_shop.indexp3
			
			save_data.shopindexevent = main_screen.end_day_shop.indexevent
			
			save_data.shopindup1 = main_screen.end_day_shop.upgrade_index1
			save_data.shopindup2 = main_screen.end_day_shop.upgrade_index2
			save_data.shopindup3 = main_screen.end_day_shop.upgrade_index3
			
			save_data.pool_index1 = main_screen.end_day_shop.pool_index1
			save_data.pool_index2 = main_screen.end_day_shop.pool_index2
			
			
			save_data.reroll_cost = main_screen.end_day_shop.reroll_cost
			save_data.realshop_reroll_cost = main_screen.end_day_shop.realshop_reroll_cost
			
#			if main_screen.end_day_shop.buy_perk_button.disabled == true: 
#				save_data.card_already_selected = true
#			else:
#				save_data.card_already_selected = false
				
			if main_screen.end_day_shop.confirm_event_button.disabled == true: 	
				save_data.event_already_selected = true
			
			save_data.pool_already_sel = main_screen.end_day_shop.pool_already_sel
			
			
			if main_screen.end_day_shop.real_shop.visible == true or main_screen.end_day_shop.passives_panel.visible == true:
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
			

			elif (main_screen.end_day_shop.shop_slots.visible == true and main_screen.end_day_shop.removal_panel.visible == true) or main_screen.daily_report != null:
				save_data.card_path_selected = true
				save_data.shop_path_selected = false
			
			else:
				save_data.card_path_selected = false
				save_data.shop_path_selected = false
			
			
			if main_screen.end_day_shop.passives_panel.visible == true and main_screen.end_day_shop.slot_p_1_button.disabled == false:
				save_data.passive_screen_open = true
	#TARGET
	
	save_data.week_due_debt = main_screen.week_due_debt
	save_data.week_debt_mult = main_screen.week_debt_mult
	save_data.early_week_debt_mult = main_screen.early_week_debt_mult
		
	#DECK
	save_data.prev_played_cards = main_screen.prev_played_cards
	save_data.full_deck = main_screen.full_deck.duplicate(true)

	save_data.current_remaining_deck = main_screen.full_deck.duplicate(true)
	var temper = main_screen.full_deck.duplicate(true)
	var deckindex= 0
	
	for x in main_screen.current_trash_deck.size():
		if temper.has(main_screen.current_trash_deck.keys()[deckindex]):
			temper.erase(main_screen.current_trash_deck.keys()[deckindex])
		deckindex += 1
	
	save_data.current_remaining_deck = temper	
	
	
	
	save_data.current_trash_deck = main_screen.current_trash_deck.duplicate(true)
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
			  "temp_stack": current_skill_button.temp_stack,
			  "level": current_skill_button.level,
			  "myindex": current_skill_button.myindex,
			  "id": current_skill_button.id,
			  "last_trigger_day": current_skill_button.last_trigger_day,
			  "is_locked": current_skill_button.is_locked,
			  "already_drawn": current_skill_button.already_drawn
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
			  "alt_stack": current_passive_button.alt_stack,
			  "sellprice": current_passive_button.sellprice,
			  "perk_count": current_passive_button.perk_count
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
	save_data.pill_sell_price = main_screen.pill_sell_price
	
	#STOCK CHOICE
	save_data.div_min = main_screen.div_min
	save_data.div_max = main_screen.div_max
	save_data.color1 = main_screen.color1
	save_data.color2 = main_screen.color2
	save_data.color3 = main_screen.color3
	save_data.stock_choice_dic = main_screen.stock_choice_dic
	
	
	#TYPE VARS
	save_data.monkey_add = main_screen.monkey_add
	save_data.monkey_mult = main_screen.monkey_mult
	
	#ETC
	
	save_data.cus_early_week_debt_mult = main_screen.cus_early_week_debt_mult
	save_data.cus_week_debt_mult = main_screen.cus_week_debt_mult
	save_data.cus_all_pool = main_screen.cus_all_pool
	save_data.cus_can_skip_card_sel = main_screen.cus_can_skip_card_sel
	save_data.cus_stacking_balance = main_screen.cus_stacking_balance
	save_data.cus_fluid_target_based_on_balance = main_screen.cus_fluid_target_based_on_balance
	save_data.cus_deduct_balance = main_screen.cus_deduct_balance
	
	save_data.cus_short_sell = main_screen.cus_short_sell
	
	
	save_data.bonus = main_screen.bonus
	save_data.lev_stack = main_screen.lev_stack
	save_data.share_stack = main_screen.share_stack
	save_data.asset_modifier = main_screen.asset_modifier
	save_data.day_start_grand_total = 0#main_screen.day_start_grand_total
	save_data.tokens = main_screen.tokens
	save_data.marked_slot_2058 = main_screen.marked_slot_2058
	save_data.cards_selected_prevday = main_screen.cards_selected_prevday
	save_data.base_token_reward = main_screen.base_token_reward
	save_data.max_token_interest = main_screen.max_token_interest
	save_data.base_lev_stack = main_screen.base_lev_stack
	save_data.base_share_stack = main_screen.base_share_stack
	save_data.last_used_skill = main_screen.last_used_skill
	save_data.start_reroll_cost = main_screen.start_reroll_cost
	save_data.rare_reroll_cost = main_screen.rare_reroll_cost
	
	save_data.rare_shop_chance = main_screen.rare_shop_chance
	save_data.cursed_shop_chance = main_screen.cursed_shop_chance
	save_data.base_hand_modify_cost = main_screen.base_hand_modify_cost
	save_data.hand_modify_cost = main_screen.hand_modify_cost
	
	save_data.negative_buy_limit = main_screen.negative_buy_limit
	save_data.short_sell_is = main_screen.short_sell_is
	save_data.short_sell_lev = main_screen.short_sell_lev
	
	save_data.card_removal_cost = main_screen.card_removal_cost
	save_data.card_upgrade_cost = main_screen.card_upgrade_cost
	save_data.perk_buy_cost = main_screen.perk_buy_cost
	save_data.next_perk_stack = main_screen.next_perk_stack
	save_data.base_perk_stack = main_screen.base_perk_stack
	save_data.pill_buy_cost = main_screen.pill_buy_cost
	save_data.temp_additional_perk_cost = main_screen.temp_additional_perk_cost
	
	save_data.min_cards_for_combo = main_screen.min_cards_for_combo
	save_data.skip_reward = main_screen.skip_reward
	save_data.trade_reward = main_screen.trade_reward
	
	save_data.base_skill_repeat_count = main_screen.base_skill_repeat_count
	save_data.sell_enabled = main_screen.sell_enabled
	
	
	save_data.opening_price = main_screen.opening_price
	save_data.week_start_price = main_screen.week_start_price
	save_data.shorts_spawned_count = main_screen.shorts_spawned_count
	save_data.add_count = main_screen.add_count
	
	save_data.rot_cost = main_screen.rot_cost
	save_data.free_hand_modif = main_screen.free_hand_modif
	
	save_data.seperator_days = main_screen.selected_stock.seperator_days
	
	save_data.id_pool = main_screen.id_pool
	save_data.type_pool = main_screen.type_pool
	
	
	#ARCHIVE
	save_data.has_won = main_screen.has_won
	save_data.is_endless = main_screen.is_endless
	save_data.game_over_triggered = main_screen.game_over_triggered
	save_data.is_archived = main_screen.is_archived
	save_data.archive_id = main_screen.archive_id
	save_data.cur_version = main_screen.cur_version
	
	
	#NAN ERROR FIX
	if save_data.gain_percent == NAN or save_data.gain_percent == INF:
		save_data.gain_percent = 0
	if save_data.opening_price == NAN or save_data.opening_price == INF:
		save_data.opening_price = 0
	
	if main_screen.balance == INF or main_screen.balance == NAN:
		save_data.balance = -404.404404
	
	if save_data.stock_data[0]["equity"] == NAN or save_data.stock_data[0]["equity"] == INF:
		save_data.stock_data[0]["equity"] = 0
	if save_data.stock_data[0]["next_close"] == NAN or save_data.stock_data[0]["next_close"] == INF:
		save_data.stock_data[0]["next_close"] = 0
	if save_data.stock_data[0]["standardclose"] == NAN or save_data.stock_data[0]["standardclose"] == INF:
		save_data.stock_data[0]["standardclose"] = 0
	if save_data.stock_data[0]["total_return"] == NAN or save_data.stock_data[0]["total_return"] == INF:
		save_data.stock_data[0]["total_return"] = 0
	
	if save_data.today_value_change == NAN or save_data.today_value_change == INF:
		save_data.today_value_change = 0
	
	if save_data.total_assets == NAN or save_data.total_assets == INF:
		save_data.total_assets = 0
		
	if save_data.week_start_price == NAN or save_data.week_start_price == INF:
		save_data.week_start_price = 0
	
#	if save_data.day_start_grand_total == NAN or save_data.day_start_grand_total == INF:
#		save_data.day_start_grand_total = 0	
		
	if save_data.phase_start_value < -90000000 or save_data.phase_start_value == NAN or save_data.phase_start_value == INF:
		save_data.phase_start_value = 0
	
	if save_data.prev_total_value < -90000000 or save_data.prev_total_value == NAN or save_data.prev_total_value == INF:
		save_data.prev_total_value = 0
		
	if save_data.total_value < -90000000 or save_data.total_value == INF or save_data.total_value == NAN:
		save_data.total_value = 0
		
	if save_data.week_start_price < -90000000 or save_data.week_start_price == INF or save_data.week_start_price == NAN:
		save_data.week_start_price = 0	
			
#	if save_data.day_start_grand_total < -90000000 or save_data.day_start_grand_total == INF or save_data.day_start_grand_total == NAN:
#		save_data.day_start_grand_total = 0	
		
	actual_save(save_data)

#	if DirAccess.dir_exists_absolute("user://save" + str(current_save_num)) == false:
#		DirAccess.make_dir_absolute("user://save" + str(current_save_num))
#
#	ResourceSaver.save(save_data, "user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres")	



func actual_save(data : SaveLoader):
	
	
	var testsavedata = {
		"tutorial_enabled": data.tutorial_enabled,
	  "difficulty": data.difficulty,
	  
	  "alt_start_current_step": data.alt_start_current_step,
		
		
	  "balance": data.balance,
	  "total_value": data.total_value,
	  "prev_total_value": data.prev_total_value,
	  "phase_start_value": data.phase_start_value,
	  "today_value_change": data.today_value_change,

	  "health": data.health,
	  "sanity": data.sanity,
	  "reputation": data.reputation,
	  "excitement": data.excitement,

	  "max_health": data.max_health,
	  "max_sanity": data.max_sanity,
	  "max_reputation": data.max_reputation,
	  "max_excitement": data.max_excitement,

	  "level": data.level,
	  "experience": data.experience,
	  "experience_mult": data.experience_mult,
	  "required_exp": data.required_exp,

	  "active_skills": data.active_skills,
	  "max_skill_reroll_count": data.max_skill_reroll_count,
	  "skill_reroll_count": data.skill_reroll_count,

	  "love_level": data.love_level,
	  "home_level": data.home_level,
	  "car_level": data.car_level,
	  "job_level": data.job_level,

	  "health_modifier": data.health_modifier,
	  "reputation_modifier": data.reputation_modifier,
	  "excitement_modifier": data.excitement_modifier,
	  "sanity_modifier": data.sanity_modifier,

	  "phase": data.phase,
	  "phase_2_onready": data.phase_2_onready,
	  "day": data.day,
	  "month": data.month,
	  "age": data.age,

	  "today_rework_day": data.today_rework_day,
	  "victory_day": data.victory_day,
	  "today_rework_week": data.today_rework_week,
	  "today_hour": data.today_hour,
	  "today_minute": data.today_minute,
	  "day_end_hour": data.day_end_hour,

	  "start_tick": data.start_tick,
	  "remaining_tick": data.remaining_tick,
	  "temp_tick": data.temp_tick,

	  "age_effects_updated": data.age_effects_updated,
	  "inflation": data.inflation,
	  "all_stat_modifier": data.all_stat_modifier,
	  
	  "total_play_time": data.total_play_time,
	
	  "camera_pos_x": data.camera_pos.x,
		"camera_pos_y": data.camera_pos.y,

		"stock_data": data.stock_data,
		"stocktooltip_dic": data.stocktooltip_dic,
		"alt_data": data.alt_data,
		
		"events_data": data.events_data,
		"last_mail_month": data.last_mail_month,
		"new_year_event": data.new_year_event,

		"bought_array": data.bought_array,
		

		"game_count": data.game_count,
		"trade_count": data.trade_count,
		"trade_amount": data.trade_amount,

		"portrait_id": data.portrait_id,

		"playtime_sec": data.playtime_sec,
		"playtime_min": data.playtime_min,
		"playtime_hr": data.playtime_hr,
		"playtime_total": data.playtime_total,

		"loan_limit": data.loan_limit,
		"loan_limit_mult": data.loan_limit_mult,
		"loaned_amount": data.loaned_amount,
		"on_loan": data.on_loan,
		"loan_dur": data.loan_dur,
		"loan_interest": data.loan_interest,
		"applied_loan_interest": data.applied_loan_interest,

		"on_bonus": data.on_bonus,
		"bonus_goal": data.bonus_goal,
		"bonus_reward": data.bonus_reward,
		"bonus_reward_mult": data.bonus_reward_mult,
		"goal_reached": data.goal_reached,

		"leverage_rate": data.leverage_rate,
		"leverage_level": data.leverage_level,

		"shorts_enabled": data.shorts_enabled,
		"sixth_sense_enabled": data.sixth_sense_enabled,
		"sixth_sense_value": data.sixth_sense_value,
		"rush_skill_enabled": data.rush_skill_enabled,
		"crit_counter": data.crit_counter,
		"second_wind_enabled": data.second_wind_enabled,
		"second_wind_month": data.second_wind_month,
		"second_wind_year": data.second_wind_year,
		"second_wind_distance": data.second_wind_distance,

		"skill_bullet_dodge_rate": data.skill_bullet_dodge_rate,
		"insider_rate": data.insider_rate,

		"luck": data.luck,
		"discount_rate": data.discount_rate,
		"max_stock_current": data.max_stock_current,
		"expense": data.expense,
		"income": data.income,
		"buffed_count": data.buffed_count,

		"daily_excitement_modifier": data.daily_excitement_modifier,
		"buy_stock_sanity_modifier": data.buy_stock_sanity_modifier,

		"skill_bullet_dodge_1_enabled": data.skill_bullet_dodge_1_enabled,
		"insider_1_enabled": data.insider_1_enabled,

		"remaining_full_charge_count": data.remaining_full_charge_count,
		"track_ownership_dur": data.track_ownership_dur,
		"specialist_enabled": data.specialist_enabled,
		"stability_enabled": data.stability_enabled,

		"dividend_mult": data.dividend_mult,
		"income_mult": data.income_mult,
		"add_income": data.add_income,

		"skill_volatile": data.skill_volatile,
		"skill_volatile_rate": data.skill_volatile_rate,
		"consilience": data.consilience,

		"time_slip_mult": data.time_slip_mult,
		"objective_mult": data.objective_mult,

		"profit_health_boost": data.profit_health_boost,
		"profit_health_boost_month": data.profit_health_boost_month,
		"profit_health_boost_year": data.profit_health_boost_year,

		"profit_sanity_boost": data.profit_sanity_boost,
		"profit_sanity_boost_month": data.profit_sanity_boost_month,
		"profit_sanity_boost_year": data.profit_sanity_boost_year,

		"profit_reputation_boost": data.profit_reputation_boost,
		"profit_reputation_boost_month": data.profit_reputation_boost_month,
		"profit_reputation_boost_year": data.profit_reputation_boost_year,

		"profit_excitement_boost": data.profit_excitement_boost,
		"profit_excitement_boost_month": data.profit_excitement_boost_month,
		"profit_excitement_boost_year": data.profit_excitement_boost_year,

		"profit_income_boost": data.profit_income_boost,
		"profit_income_boost_month": data.profit_income_boost_month,
		"profit_income_boost_year": data.profit_income_boost_year,

		"year_objective_amount": data.year_objective_amount,
		"year_objective_percent": data.year_objective_percent,
		"year_objective_reward": data.year_objective_reward,
		"year_objective_penalty": data.year_objective_penalty,

		"sp": data.sp,
		"loanlimit_lv": data.loanlimit_lv,
		"loanlimit_lv_max": data.loanlimit_lv_max,
		"reroll_lv": data.reroll_lv,
		"reroll_lv_max": data.reroll_lv_max,
		"health_lv": data.health_lv,
		"health_lv_max": data.health_lv_max,
		"sanity_lv": data.sanity_lv,
		"sanity_lv_max": data.sanity_lv_max,
		"reputation_lv": data.reputation_lv,
		"reputation_lv_max": data.reputation_lv_max,
		"excitement_lv": data.excitement_lv,
		"excitement_lv_max": data.excitement_lv_max,
		"luck_lv": data.luck_lv,
		"luck_lv_max": data.luck_lv_max,
		"income_lv": data.income_lv,
		"income_lv_max": data.income_lv_max,
		"deflation_lv": data.deflation_lv,
		"deflation_lv_max": data.deflation_lv_max,
		"charge_lv": data.charge_lv,
		"charge_lv_max": data.charge_lv_max,

		"game_just_started": data.game_just_started,
		"bought_amount": data.bought_amount,
		"base_remaining_sells": data.base_remaining_sells,
		"base_remaining_discards": data.base_remaining_discards,
		"start_balance": data.start_balance,
		"total_assets": data.total_assets,
		"gain_percent": data.gain_percent,
		"remaining_sells": data.remaining_sells,
		"remaining_discards": data.remaining_discards,
		"phase_is_buy": data.phase_is_buy,
		"remaining_rare_reroll": data.remaining_rare_reroll,
		"base_max_card_count": data.base_max_card_count,
		"max_card_count": data.max_card_count,
		"card_modif_mult": data.card_modif_mult,
		"card_modif_add": data.card_modif_add,
		"card_modif_temp": data.card_modif_temp,
		
		
		"start_pool": data.start_pool,
		"shop_loaded": data.shop_loaded,
		"already_upgraded": data.already_upgraded,
		"shopindex1": data.shopindex1,
		"shop_perk_cursed": data.shop_perk_cursed,
		"shopindex2": data.shopindex2,
		"shopindex3": data.shopindex3,
		"shopindex4": data.shopindex4,
		"shopindex5": data.shopindex5,
		"shopindex6": data.shopindex6,
		"posi_birdcard": data.posi_birdcard,
		"nega_birdcard": data.nega_birdcard,
		"shoppillindex1": data.shoppillindex1,
		"shoppillindex2": data.shoppillindex2,
		"pill1_already_selected": data.pill1_already_selected,
		"pill2_already_selected": data.pill2_already_selected,
		"perk1_already_selected": data.perk1_already_selected,
		"perk2_already_selected": data.perk2_already_selected,
		"shopindexp1": data.shopindexp1,
		"shopindexp2": data.shopindexp2,
		"shopindexp3": data.shopindexp3,
		"shopindexevent": data.shopindexevent,
		"shopindup1": data.shopindup1,
		"shopindup2": data.shopindup2,
		"shopindup3": data.shopindup3,
		"pool_index1": data.pool_index1,
		"pool_index2": data.pool_index2,
		"reroll_cost": data.reroll_cost,
		"realshop_reroll_cost": data.realshop_reroll_cost,

		"card_already_selected": data.card_already_selected,
		"event_already_selected": data.event_already_selected,
		"pool_already_sel": data.pool_already_sel,
		"shop_path_selected": data.shop_path_selected,
		"card_path_selected": data.card_path_selected,
		"passive_screen_open": data.passive_screen_open,

		"select_upgrade_card_dictkey": data.select_upgrade_card_dictkey,
		"select_upgrade_myindex": data.select_upgrade_myindex,
		"card_already_upgraded": data.card_already_upgraded,

		"week_due_debt": data.week_due_debt,
		"week_debt_mult": data.week_debt_mult,
		"early_week_debt_mult": data.early_week_debt_mult,

		"full_deck": data.full_deck,
		"current_remaining_deck": data.current_remaining_deck,
		"current_trash_deck": data.current_trash_deck,
		"current_hand": data.current_hand,
		
		"prev_played_cards": data.prev_played_cards,
		"character_skill_id": data.character_skill_id,
		"all_skill_buttons": data.all_skill_buttons,
		"all_skill_indexes": data.all_skill_indexes,
		"all_skill_dickeys": data.all_skill_dickeys,
		"skill_slot": data.skill_slot,
		"active_skills_data": data.active_skills_data,

		"all_passive_buttons": data.all_passive_buttons,
		"all_passive_indexes": data.all_passive_indexes,
		"passive_slot": data.passive_slot,
		"passive_data": data.passive_data,
		"prev_event_index": data.prev_event_index,

		"all_perk_indexes": data.all_perk_indexes,
		"max_perk": data.max_perk,
		"all_pill_indexes": data.all_pill_indexes,
		"max_pill": data.max_pill,
		"perk_cd": data.perk_cd,
		"next_perk_cd": data.next_perk_cd,
		"pill_sell_price": data.pill_sell_price,

		"div_min": data.div_min,
		"div_max": data.div_max,
		"color1": data.color1,
		"color2": data.color2,
		"color3": data.color3,
		"stock_choice_dic": data.stock_choice_dic,
		

		"cus_early_week_debt_mult": data.cus_early_week_debt_mult,
		"cus_week_debt_mult": data.cus_week_debt_mult,
		"cus_all_pool": data.cus_all_pool,
		"cus_can_skip_card_sel": data.cus_can_skip_card_sel,
		"cus_stacking_balance": data.cus_stacking_balance,
		"cus_fluid_target_based_on_balance": data.cus_fluid_target_based_on_balance,
		"cus_deduct_balance": data.cus_deduct_balance,
		"cus_short_sell":data.cus_short_sell,
		
		"bonus": data.bonus,
		"lev_stack": data.lev_stack,
		"share_stack": data.share_stack,
		"asset_modifier": data.asset_modifier,
		"day_start_grand_total": data.day_start_grand_total,
		"tokens": data.tokens,
		"cards_selected_prevday": data.cards_selected_prevday,
		"marked_slot_2058": data.marked_slot_2058,
		"base_token_reward": data.base_token_reward,
		"max_token_interest": data.max_token_interest,
		"base_lev_stack": data.base_lev_stack,
		"base_share_stack": data.base_share_stack,
		"last_used_skill": data.last_used_skill,
		"start_reroll_cost": data.start_reroll_cost,
		"rare_reroll_cost": data.rare_reroll_cost,

		"rare_shop_chance": data.rare_shop_chance,
		"cursed_shop_chance": data.cursed_shop_chance,
		"base_hand_modify_cost": data.base_hand_modify_cost,
		"hand_modify_cost": data.hand_modify_cost,

		"negative_buy_limit": data.negative_buy_limit,
		"short_sell_is": data.short_sell_is,
		"short_sell_lev": data.short_sell_lev,

		"card_removal_cost": data.card_removal_cost,
		"card_upgrade_cost": data.card_upgrade_cost,
		"perk_buy_cost": data.perk_buy_cost,
		"next_perk_stack": data.next_perk_stack,
		"base_perk_stack": data.base_perk_stack,
		"temp_additional_perk_cost": data.temp_additional_perk_cost,
		"pill_buy_cost": data.pill_buy_cost,

		"min_cards_for_combo": data.min_cards_for_combo,
		"skip_reward": data.skip_reward,
		"trade_reward": data.trade_reward,
		
		"monkey_add": data.monkey_add,
		"monkey_mult": data.monkey_mult,
		
		"base_skill_repeat_count": data.base_skill_repeat_count,
		"sell_enabled": data.sell_enabled,
		
		"opening_price": data.opening_price,
		"week_start_price": data.week_start_price,
		"shorts_spawned_count": data.shorts_spawned_count,
		"add_count": data.add_count,
		
		"rot_cost": data.rot_cost,
		"free_hand_modif": data.free_hand_modif,
		
		"seperator_days": data.seperator_days,
		
		"id_pool": data.id_pool,
		"type_pool": data.type_pool,
		
		
		"has_won": data.has_won,
		"is_endless": data.is_endless,
		"game_over_triggered": data.game_over_triggered,
		"is_archived": data.is_archived,
		"archive_id": data.archive_id,
		"cur_version": data.cur_version
	}
	
	
	if main_screen.is_archived == false:
		if DirAccess.dir_exists_absolute("user://save" + str(current_save_num)) == false:
			DirAccess.make_dir_absolute("user://save" + str(current_save_num))
		
		var save_file = FileAccess.open("user://save" + str(current_save_num) + "/savejson" + str(current_save_num) + ".save", FileAccess.WRITE)	
		
		
		
		var jsonstring = JSON.stringify(testsavedata)
		
		save_file.store_line(jsonstring)

		save_file.close()
	
	else:
		if DirAccess.dir_exists_absolute("user://archive") == false:
			DirAccess.make_dir_absolute("user://archive")
			
		DirAccess.make_dir_absolute("user://archive/" + str(main_screen.archive_id))
		
		var save_file = FileAccess.open("user://archive/" + str(main_screen.archive_id) + "/archive.save", FileAccess.WRITE)	
		
		
		
		var jsonstring = JSON.stringify(testsavedata)
		
		save_file.store_line(jsonstring)

		save_file.close()
		
	
func load_game(loading_archive_numb : int = SaveNum.archive_id):
#	if FileAccess.file_exists("user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres"):
#		var save_data : SaveLoader = SafeResourceLoader.load("user://save" + str(current_save_num) + "/savegame" + str(current_save_num) + ".tres") as SaveLoader
#
#
#		if save_data == null:
#			print("error - no save but trying to load")
#
	SaveNum.archive_id = 0
	
	var parsed_save
	
	var savefile
		
	if FileAccess.file_exists("user://save" + str(current_save_num) + "/savejson" + str(current_save_num) + ".save") or FileAccess.file_exists("user://archive/" + str(loading_archive_numb) + "/archive.save"):
		
		if loading_archive_numb == 0:
			savefile = FileAccess.open("user://save" + str(current_save_num) + "/savejson" + str(current_save_num) + ".save", FileAccess.READ)
		
		else:
			savefile = FileAccess.open("user://archive/" + str(loading_archive_numb) + "/archive.save", FileAccess.READ)
		
		parsed_save = JSON.parse_string(savefile.get_as_text())
		
		savefile.close()
		
		main_screen.is_new_save = false
		main_screen.saveload_finished = false
		#main_screen.start_day_button.visible = false
		main_screen.start_button_contro.visible = false
		main_screen.color_rect.visible = false
		main_screen.button_controls.visible = true
		
		#VARIABLES TO LOAD

			
		main_screen.tutorial_enabled = parsed_save["tutorial_enabled"]
		main_screen.difficulty = parsed_save["difficulty"]
		
		if parsed_save.has("alt_start_current_step") == true:
			main_screen.alt_start_current_step = parsed_save["alt_start_current_step"]
		
		if parsed_save.has("is_archived"):
			main_screen.is_archived = parsed_save["is_archived"]
			main_screen.has_won = parsed_save["has_won"]
			
			main_screen.game_over_triggered = parsed_save["game_over_triggered"]
			main_screen.archive_id = parsed_save["archive_id"]
			main_screen.cur_version = parsed_save["cur_version"]
		if parsed_save.has("is_endless"):
			main_screen.is_endless = parsed_save["is_endless"]

		#BALANCE RELATED
		if parsed_save["balance"] != null:
			if parsed_save["balance"] == -404.404404:
				main_screen.balance = INF
			else:
				main_screen.balance = parsed_save["balance"]
			
			
		if parsed_save["total_value"] != null:
			main_screen.total_value = parsed_save["total_value"]
			main_screen.prev_total_value = parsed_save["prev_total_value"]
			main_screen.phase_start_value = parsed_save["phase_start_value"]
			main_screen.today_value_change = parsed_save["today_value_change"]


		#PLAYER RELATED
		if parsed_save["health"] != null:
			main_screen.health = parsed_save["health"]
			main_screen.sanity = parsed_save["sanity"]
			main_screen.reputation = parsed_save["reputation"]
			main_screen.excitement = parsed_save["excitement"]

			main_screen.max_health = parsed_save["max_health"]
			main_screen.max_sanity = parsed_save["max_sanity"]
			main_screen.max_reputation = parsed_save["max_reputation"]
			main_screen.max_excitement = parsed_save["max_excitement"]	


		if parsed_save["level"] != null:
			main_screen.level = parsed_save["level"]
			main_screen.experience = parsed_save["experience"]
			main_screen.experience_mult = parsed_save["experience_mult"]
			main_screen.required_exp = parsed_save["required_exp"]	

		if parsed_save["active_skills"] != null:
			if parsed_save["active_skills"].size() > 0:
				var array_index = 0
				for x in parsed_save["active_skills"].size():
					main_screen.loadup_skill(parsed_save["active_skills"][array_index])
					array_index += 1

		main_screen.max_skill_reroll_count = parsed_save["max_skill_reroll_count"]
		main_screen.skill_reroll_count = parsed_save["skill_reroll_count"]


		if parsed_save["love_level"] != null:
			main_screen.love_level = parsed_save["love_level"]
			main_screen.car_level = parsed_save["car_level"]
			main_screen.job_level = parsed_save["job_level"]
			main_screen.home_level = parsed_save["home_level"]

			main_screen.health_modifier = parsed_save["health_modifier"]
			main_screen.excitement_modifier = parsed_save["excitement_modifier"]
			main_screen.sanity_modifier = parsed_save["sanity_modifier"]
			main_screen.reputation_modifier = parsed_save["reputation_modifier"]


		#SETTINGS RELATED
		
		if parsed_save.has("cus_early_week_debt_mult"):
			main_screen.cus_early_week_debt_mult = parsed_save["cus_early_week_debt_mult"]
			main_screen.cus_week_debt_mult = parsed_save["cus_week_debt_mult"]
			main_screen.cus_all_pool = parsed_save["cus_all_pool"]
			main_screen.cus_can_skip_card_sel = parsed_save["cus_can_skip_card_sel"]
			main_screen.cus_stacking_balance = parsed_save["cus_stacking_balance"]
			main_screen.cus_fluid_target_based_on_balance = parsed_save["cus_fluid_target_based_on_balance"]
			main_screen.cus_deduct_balance = parsed_save["cus_deduct_balance"]
		if parsed_save.has("cus_short_sell"):
			main_screen.cus_short_sell = parsed_save["cus_short_sell"]
			
		if parsed_save["age"] != null:
			main_screen.today_age = parsed_save["age"]
		if parsed_save["day"] != null:
			main_screen.today_day = parsed_save["day"]
		if parsed_save["month"] != null:
			main_screen.today_month = parsed_save["month"]	

		main_screen.today_rework_day = parsed_save["today_rework_day"]
		#main_screen.victory_day = parsed_save["victory_day"]
		main_screen.today_rework_week = parsed_save["today_rework_week"]
		main_screen.today_hour = parsed_save["today_hour"]
		main_screen.today_minute = parsed_save["today_minute"]
		main_screen.day_end_hour = parsed_save["day_end_hour"]

		main_screen.start_tick = parsed_save["start_tick"]
		main_screen.remaining_tick = parsed_save["remaining_tick"]
		
		if parsed_save.has("start_pool"):
			main_screen.start_pool = parsed_save["start_pool"]
		
		if main_screen.day_end_hour == main_screen.today_hour and parsed_save["shop_loaded"] == false:
			#main_screen.start_day_button.visible = false
			main_screen.start_button_contro.visible = false
			main_screen.end_day_button.visible = true


		main_screen.age_effects_updated = parsed_save["age_effects_updated"]

		if parsed_save["phase"] != null:
			main_screen.phase = parsed_save["phase"]

		main_screen.phase_2_onready = parsed_save["phase_2_onready"]

		if main_screen.phase == 1 and main_screen.phase_2_onready == true:
			main_screen.play_button.visible = false
			main_screen.stop_button.visible = false
			main_screen.play_stop_frame.visible = false
			main_screen.next_phase_button.visible = true
			main_screen.phase_2_onready = true

		
		main_screen.total_play_time = parsed_save["total_play_time"]
		
		#INFLATION RELATED
		main_screen.inflation = parsed_save["inflation"]
		main_screen.all_stat_modifier = parsed_save["all_stat_modifier"]


		#STOCKS RELATED
		var current_stock : stock
		var current_stock_numb = 0
		var dictionary_numb = "0"
		
		
		main_screen.alt_data = parsed_save["alt_data"]
		if parsed_save["stock_data"].size() != 0:

			for x in parsed_save["stock_data"].size():

				print(parsed_save["stock_data"][dictionary_numb]["stock_name"])

				if parsed_save.has("seperator_days"):
					main_screen.add_new_stock(parsed_save["stock_data"][dictionary_numb]["rand_id"], parsed_save["stock_data"][dictionary_numb]["stock_name"], parsed_save["stock_data"][dictionary_numb]["stock_color"], (parsed_save["stock_data"][dictionary_numb]["stock_day"])-1, parsed_save["stock_data"][dictionary_numb]["price_multiplier"], parsed_save["seperator_days"])
				else:
					main_screen.add_new_stock(parsed_save["stock_data"][dictionary_numb]["rand_id"], parsed_save["stock_data"][dictionary_numb]["stock_name"], parsed_save["stock_data"][dictionary_numb]["stock_color"], (parsed_save["stock_data"][dictionary_numb]["stock_day"])-1, parsed_save["stock_data"][dictionary_numb]["price_multiplier"])

				
				main_screen.new_stock.gen_finished = true
				
				
				var stocksavefile
				
				if parsed_save.has("is_archived") == true:
					if parsed_save["is_archived"] == false:	
						stocksavefile = FileAccess.open("user://save" + str(current_save_num) + "/" + str(parsed_save["stock_data"][dictionary_numb]["rand_id"]) + ".save", FileAccess.READ)
					else:
						stocksavefile = FileAccess.open("user://archive/" + str(parsed_save["archive_id"]) + "/" + str(parsed_save["stock_data"][dictionary_numb]["rand_id"]) + ".save", FileAccess.READ)
					
				else:
					stocksavefile = FileAccess.open("user://save" + str(current_save_num) + "/" + str(parsed_save["stock_data"][dictionary_numb]["rand_id"]) + ".save", FileAccess.READ)
					
				var parsed_stock_data = JSON.parse_string(stocksavefile.get_as_text())
				stocksavefile.close()
				var temp_new_stock_save = SaveStockData.new()
				temp_new_stock_save.stock_data_dic = parsed_stock_data["stock_data_dic"]
				#main_screen.new_stock.new_stock_save = parsed_stock_data["stock_data_dic"]
				
				
				
				#main_screen.new_stock.new_stock_save = SafeResourceLoader.load("user://save" + str(SaveNum.save_number) + "/" + str(main_screen.new_stock.rand_id) + ".tres")
				main_screen.new_stock.symbol = parsed_save["stock_data"][dictionary_numb]["symbol"]

				main_screen.new_stock.prev_close = parsed_save["stock_data"][dictionary_numb]["prev_close"]
				main_screen.new_stock.last_save_day_index = parsed_save["stock_data"][dictionary_numb]["last_save_day_index"]
				main_screen.new_stock.last_stock_data_dic_index = parsed_save["stock_data"][dictionary_numb]["last_stock_data_dic_index"]

				main_screen.new_stock.shares = parsed_save["stock_data"][dictionary_numb]["shares"]
				main_screen.new_stock.equity = parsed_save["stock_data"][dictionary_numb]["equity"]
				print("EQUITY" + str(parsed_save["stock_data"][dictionary_numb]["equity"]))
				main_screen.new_stock.avg_cost = parsed_save["stock_data"][dictionary_numb]["avg_cost"]
				main_screen.new_stock.total_return = parsed_save["stock_data"][dictionary_numb]["total_return"]
				main_screen.new_stock.owned_dur = parsed_save["stock_data"][dictionary_numb]["owned_dur"]

				main_screen.new_stock.my_sector = parsed_save["stock_data"][dictionary_numb]["sector"]
				main_screen.new_stock.dividend = parsed_save["stock_data"][dictionary_numb]["dividend"]

				main_screen.new_stock.mytrait = parsed_save["stock_data"][dictionary_numb]["mytrait"]

				main_screen.new_stock.next_close = parsed_save["stock_data"][dictionary_numb]["next_close"]
				main_screen.new_stock.paststandardclose = parsed_save["stock_data"][dictionary_numb]["paststandardclose"]
				main_screen.new_stock.standardclose = parsed_save["stock_data"][dictionary_numb]["standardclose"]
				main_screen.new_stock.base_volatility = parsed_save["stock_data"][dictionary_numb]["base_volatility"]

				if parsed_save["stock_data"][dictionary_numb]["amount_bought"] != 0:
					main_screen.buy_stock(main_screen.new_stock, parsed_save["stock_data"][dictionary_numb]["amount_bought"])
					print(main_screen.new_stock.amount_bought)

				print(main_screen.new_stock.day)
				
				var temp = int(dictionary_numb) + 1
				dictionary_numb = str(temp)

				main_screen.refresh_visible_stocks()

		var tooltipindex = 0
		for x in parsed_save["stocktooltip_dic"].size():
			while parsed_save["stocktooltip_dic"].has(tooltipindex) == false:
				tooltipindex += 1
			main_screen.all_stocks[0].my_connected_button.add_tooltip_text(parsed_save["stocktooltip_dic"][tooltipindex]["title"], parsed_save["stocktooltip_dic"][tooltipindex]["desc"], parsed_save["stocktooltip_dic"][tooltipindex]["duration"])	
			tooltipindex += 1
				
		#SHOP RELATED

		#main_screen.bought_array = parsed_save["bought_array"]
		

		#EVENTS RELATED
		main_screen.last_mail_month = parsed_save["last_mail_month"]
		main_screen.new_year_event = parsed_save["new_year_event"]
		if parsed_save["events_data"].size() != 0:
			var event_index = 0
			var events_dict_numb = 0
			
			for x in parsed_save["events_data"].size():
				main_screen.load_new_event(
					parsed_save["events_data"][events_dict_numb]["event_id"],
					parsed_save["events_data"][events_dict_numb]["event_id"],
					parsed_save["events_data"][events_dict_numb]["choice_numb"],
					parsed_save["events_data"][events_dict_numb]["duration"],
					parsed_save["events_data"][events_dict_numb]["already_triggered"],
					parsed_save["events_data"][events_dict_numb]["personal_var"]
				)
				
				events_dict_numb += 1
				event_index += 1

		#STATS RELATED
		main_screen.trade_amount = parsed_save["trade_amount"]
		main_screen.trade_count = parsed_save["trade_count"]

		#PORTRAIT RELATED
		main_screen.portrait_id = parsed_save["portrait_id"]
		main_screen.profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(parsed_save["portrait_id"]) + ".png")

		#TIME RELATED
		main_screen.playtime_sec = parsed_save["playtime_sec"]
		main_screen.playtime_min = parsed_save["playtime_min"]
		main_screen.playtime_hr = parsed_save["playtime_hr"]
		main_screen.playtime_total = parsed_save["playtime_total"]

		#LOAN
		main_screen.loan_limit = parsed_save["loan_limit"]
		main_screen.loan_limit_mult = parsed_save["loan_limit_mult"]
		main_screen.on_loan = parsed_save["on_loan"]

		if main_screen.phase == 2:
			main_screen.loaned_amount = parsed_save["loaned_amount"] - parsed_save["applied_loan_interest"]
			main_screen.loan_dur = parsed_save["loan_dur"] - 1

		main_screen.loan_interest = parsed_save["loan_interest"]
		main_screen.applied_loan_interest = parsed_save["applied_loan_interest"]

		#LEVERAGE RELATED
		main_screen.leverage_rate = parsed_save["leverage_rate"]
		main_screen.leverage_level = parsed_save["leverage_level"]

		#OBJ RELATED
		main_screen.on_bonus = parsed_save["on_bonus"]
		main_screen.bonus_goal = parsed_save["bonus_goal"]
		main_screen.bonus_reward = parsed_save["bonus_reward"]
		main_screen.bonus_reward_mult = parsed_save["bonus_reward_mult"]
		main_screen.goal_reached = parsed_save["goal_reached"]

		#EXTRA SKILL EVENT RELATED VARS
		main_screen.shorts_enabled = parsed_save["shorts_enabled"]
		main_screen.sixth_sense_enabled = parsed_save["sixth_sense_enabled"]
		main_screen.sixth_sense_value = parsed_save["sixth_sense_value"]
		main_screen.rush_skill_enabled = parsed_save["rush_skill_enabled"]
		main_screen.second_wind_enabled = parsed_save["second_wind_enabled"]
		main_screen.second_wind_month = parsed_save["second_wind_month"]
		main_screen.second_wind_year = parsed_save["second_wind_year"]
		main_screen.second_wind_distance = parsed_save["second_wind_distance"]

		main_screen.skill_bullet_dodge_rate = parsed_save["skill_bullet_dodge_rate"]
		main_screen.insider_rate = parsed_save["insider_rate"]

		main_screen.luck = parsed_save["luck"]
		main_screen.discount_rate = parsed_save["discount_rate"]
		main_screen.max_stock_current = parsed_save["max_stock_current"]
		main_screen.expense = parsed_save["expense"]
		main_screen.income = parsed_save["income"]
		main_screen.daily_excitement_modifier = parsed_save["daily_excitement_modifier"]
		main_screen.buy_stock_sanity_modifier = parsed_save["buy_stock_sanity_modifier"]
		main_screen.buffed_count = parsed_save["buffed_count"]
		main_screen.crit_counter = parsed_save["crit_counter"]
		main_screen.insider_1_enabled = parsed_save["insider_1_enabled"]
		main_screen.skill_bullet_dodge_1_enabled = parsed_save["skill_bullet_dodge_1_enabled"]

		main_screen.remaining_full_charge_count = parsed_save["remaining_full_charge_count"]
		main_screen.track_ownership_dur = parsed_save["track_ownership_dur"]
		main_screen.specialist_enabled = parsed_save["specialist_enabled"]
		main_screen.stability_enabled = parsed_save["stability_enabled"]

		main_screen.dividend_mult = parsed_save["dividend_mult"]
		main_screen.income_mult = parsed_save["income_mult"]
		main_screen.add_income = parsed_save["add_income"]

		main_screen.skill_volatile = parsed_save["skill_volatile"]
		main_screen.skill_volatile_rate = parsed_save["skill_volatile_rate"]
		main_screen.consilience = parsed_save["consilience"]
		main_screen.time_slip_mult = parsed_save["time_slip_mult"]
		main_screen.objective_mult = parsed_save["objective_mult"]

		main_screen.profit_health_boost = parsed_save["profit_health_boost"]
		main_screen.profit_health_boost_month = parsed_save["profit_health_boost_month"]
		main_screen.profit_health_boost_year = parsed_save["profit_health_boost_year"]

		main_screen.profit_sanity_boost = parsed_save["profit_sanity_boost"]
		main_screen.profit_sanity_boost_month = parsed_save["profit_sanity_boost_month"]
		main_screen.profit_sanity_boost_year = parsed_save["profit_sanity_boost_year"]

		main_screen.profit_reputation_boost = parsed_save["profit_reputation_boost"]
		main_screen.profit_reputation_boost_month = parsed_save["profit_reputation_boost_month"]
		main_screen.profit_reputation_boost_year = parsed_save["profit_reputation_boost_year"]

		main_screen.profit_excitement_boost = parsed_save["profit_excitement_boost"]
		main_screen.profit_excitement_boost_month = parsed_save["profit_excitement_boost_month"]
		main_screen.profit_excitement_boost_year = parsed_save["profit_excitement_boost_year"]

		main_screen.profit_income_boost = parsed_save["profit_income_boost"]
		main_screen.profit_income_boost_month = parsed_save["profit_income_boost_month"]
		main_screen.profit_income_boost_year = parsed_save["profit_income_boost_year"]

		#OBJECTIVE
		main_screen.year_objective_amount = parsed_save["year_objective_amount"]
		main_screen.year_objective_percent = parsed_save["year_objective_percent"]
		main_screen.year_objective_reward = parsed_save["year_objective_reward"]
		main_screen.year_objective_penalty = parsed_save["year_objective_penalty"]

		#UPGRADES
		main_screen.sp = parsed_save["sp"]
		main_screen.loanlimit_lv = parsed_save["loanlimit_lv"]
		main_screen.loanlimit_lv = parsed_save["loanlimit_lv"]
		main_screen.reroll_lv = parsed_save["reroll_lv"]
		main_screen.reroll_lv_max = parsed_save["reroll_lv_max"]
		main_screen.health_lv = parsed_save["health_lv"]
		main_screen.health_lv_max = parsed_save["health_lv_max"]
		main_screen.sanity_lv = parsed_save["sanity_lv"]
		main_screen.sanity_lv_max = parsed_save["sanity_lv_max"]
		main_screen.reputation_lv = parsed_save["reputation_lv"]
		main_screen.reputation_lv_max = parsed_save["reputation_lv_max"]
		main_screen.excitement_lv = parsed_save["excitement_lv"]
		main_screen.excitement_lv_max = parsed_save["excitement_lv_max"]
		main_screen.luck_lv = parsed_save["luck_lv"]
		main_screen.luck_lv_max = parsed_save["luck_lv_max"]
		main_screen.income_lv = parsed_save["income_lv"]
		main_screen.income_lv_max = parsed_save["income_lv_max"]
		main_screen.deflation_lv = parsed_save["deflation_lv"]
		main_screen.deflation_lv_max = parsed_save["deflation_lv_max"]
		main_screen.charge_lv = parsed_save["charge_lv"]
		main_screen.charge_lv_max = parsed_save["charge_lv_max"]

		#TARGET
		main_screen.week_due_debt = parsed_save["week_due_debt"]
		if parsed_save.has("week_debt_mult"):
			main_screen.week_debt_mult = parsed_save["week_debt_mult"]
		if parsed_save.has("early_week_debt_mult"):
			main_screen.early_week_debt_mult = parsed_save["early_week_debt_mult"]
		
		
		
		#PASSIVE SKILLS	
		if parsed_save.has("id_pool"):
			for x in parsed_save["id_pool"]:
				main_screen.id_pool += [int(x)]
				
			ItemDic.type_pool = parsed_save["type_pool"].duplicate()
			
			#main_screen.id_pool = parsed_save["id_pool"]
		
		
		
		main_screen.passive_slot = parsed_save["passive_slot"]
		var xxx = "0"
		var current_passive_button : MyPassiveButton
		for x in parsed_save["all_passive_indexes"].size():
			main_screen.add_new_passive_button(parsed_save["all_passive_indexes"][int(xxx)], false)
			current_passive_button = main_screen.all_passive_buttons[int(xxx)]
			
			current_passive_button.stack = parsed_save["passive_data"][xxx]["stack"]
			current_passive_button.alt_stack = parsed_save["passive_data"][xxx]["alt_stack"]
			current_passive_button.sellprice = parsed_save["passive_data"][xxx]["sellprice"]
			current_passive_button.perk_count = parsed_save["passive_data"][xxx]["perk_count"]
			
			#var curstack = parsed_save["passive_data"][xxx]["stack"]
			
			current_passive_button.stack = parsed_save["passive_data"][xxx]["stack"]
			
			xxx = str(int(xxx) + 1)
		
		for x in parsed_save["prev_event_index"]:
			main_screen.prev_event_index += [int(x)]
		
		
		#DECK
		main_screen.full_deck = parsed_save["full_deck"]
		main_screen.current_remaining_deck = parsed_save["current_remaining_deck"]
		if main_screen.current_remaining_deck.size() > 0:
			main_screen.remaining_cards_button.disabled = false

		main_screen.current_trash_deck = parsed_save["current_trash_deck"]
		if main_screen.current_trash_deck.size() > 0:
			main_screen.discard_cards_button.disabled = false 

		main_screen.current_hand = parsed_save["current_hand"]
		
		
		
		#ACTIVE SKILLS
		main_screen.character_skill_id = parsed_save["character_skill_id"]
		main_screen.skill_slot = parsed_save["skill_slot"]

		
#		var skillbutton_count = 0
#		for x in main_screen.queued_skills.get_children():
#			if x is MySkillButton:
#				skillbutton_count += 1
#
#		if skillbutton_count > main_screen.skill_slot:
#
#			for x in skillbutton_count - main_screen.skill_slot:
#				#if queued_skills.get_child(0) is MySkillButton:
#				var tar
#
#				tar = main_screen.queued_skills.get_children().pick_random()
#
#				while !(tar is MySkillButton):
#					tar = main_screen.queued_skills.get_children().pick_random()
#
#				tar.free()
		
		var seperation = 0
		
		
		
		if main_screen.skill_slot > 10:
			while main_screen.queued_skills.size.x >= 810:
				#print("updating seperation")
				main_screen.queued_skills.add_theme_constant_override("separation", seperation)
				seperation -= 1
				main_screen.queued_skills.size.x = 809
				
		elif main_screen.skill_slot == 0:
			seperation = 1
			main_screen.queued_skills.add_theme_constant_override("separation", seperation)
			main_screen.queued_skills.size.x = 809
			
		else:
			main_screen.queued_skills.size.x = 0
			while main_screen.queued_skills.size.x < 810:
				#print("updating seperation")
				main_screen.queued_skills.add_theme_constant_override("separation", seperation)
				seperation += 1
				main_screen.queued_skills.size.x = 0
					
				#main_screen.queued_skills.add_theme_constant_override("separation", seperation)
			#main_screen.queued_skills.size.x = 809

		var current_skill_button : MySkillButton

		#CHARACTER SKILL
		main_screen.add_character_skill_button()
		
		current_skill_button = main_screen.all_skill_buttons[0]
			
		if parsed_save["active_skills_data"]["0"]["remaining_cd"] > 0:
			current_skill_button.cooldown_progress_bar.value = parsed_save["active_skills_data"]["0"]["remaining_cd"]
			current_skill_button.cooldown_display.text = "[center]" + str(current_skill_button.cooldown_progress_bar.value)
			current_skill_button.cooldown_progress_bar.visible = true
			
		if parsed_save["active_skills_data"]["0"]["remaining_trigger_time"] > 0:
			current_skill_button.button_pressed = true
			current_skill_button.remaining_trigger_time = parsed_save["active_skills_data"]["0"]["remaining_trigger_time"]
			current_skill_button.cooldown_progress_bar.visible = false
			current_skill_button.skill_shine.visible = true
		current_skill_button.stack = parsed_save["active_skills_data"]["0"]["stack"]
		current_skill_button.temp_stack = parsed_save["active_skills_data"]["0"]["temp_stack"]
		current_skill_button.level = parsed_save["active_skills_data"]["0"]["level"]
		
		if parsed_save["active_skills_data"]["0"].has("last_trigger_day"):
			current_skill_button.last_trigger_day = parsed_save["active_skills_data"]["0"]["last_trigger_day"]
			current_skill_button.is_locked = parsed_save["active_skills_data"]["0"]["is_locked"]
			current_skill_button.already_drawn = parsed_save["active_skills_data"]["0"]["already_drawn"]
		#ALL ACTIVE SKILLS
		var xx = 1
		var idnsf = 0
		
		if parsed_save.has("prev_played_cards"):
			main_screen.prev_played_cards = parsed_save.prev_played_cards
		
		for x in parsed_save["all_skill_indexes"].size():
			if parsed_save["all_skill_dickeys"].size() > idnsf:
				main_screen.add_new_skill_button(parsed_save["all_skill_dickeys"][idnsf])
			else:
				main_screen.add_new_skill_button("NULL")
				
				
			current_skill_button = main_screen.all_skill_buttons[xx]

			current_skill_button.stack = parsed_save["active_skills_data"][str(xx)]["stack"]
			current_skill_button.temp_stack = parsed_save["active_skills_data"][str(xx)]["temp_stack"]
			current_skill_button.level = parsed_save["active_skills_data"][str(xx)]["level"]
			
			if parsed_save["active_skills_data"][str(xx)].has("last_trigger_day"):
				current_skill_button.last_trigger_day = parsed_save["active_skills_data"][str(xx)]["last_trigger_day"]
				current_skill_button.is_locked = parsed_save["active_skills_data"][str(xx)]["is_locked"]
				current_skill_button.already_drawn = parsed_save["active_skills_data"][str(xx)]["already_drawn"]
			
			current_skill_button.setup_button()
			
			idnsf += 1
			xx += 1
		
		
		
		#PILL PERK
	
		main_screen.max_perk = parsed_save["max_perk"]
		
		if main_screen.max_pill != parsed_save["max_pill"]:
			main_screen.max_pill = parsed_save["max_pill"]
		main_screen.perk_cd = parsed_save["perk_cd"]
		main_screen.next_perk_cd = parsed_save["next_perk_cd"]
		
		if parsed_save.has("pill_sell_price") == true:
			main_screen.pill_sell_price = parsed_save["pill_sell_price"]

		var pix = 0
		for x in parsed_save["all_perk_indexes"].size():
			main_screen.add_new_perk(parsed_save["all_perk_indexes"][pix])
			pix += 1
		pix = 0
		for x in parsed_save["all_pill_indexes"].size():
			main_screen.add_new_pill(parsed_save["all_pill_indexes"][pix])
			pix += 1
			
		#STOCK CHOICE
		main_screen.div_min = parsed_save["div_min"]
		main_screen.div_max = parsed_save["div_max"]
		main_screen.color1 = parsed_save["color1"]
		main_screen.color2 = parsed_save["color2"]
		main_screen.color3 = parsed_save["color3"]
		main_screen.stock_choice_dic = parsed_save["stock_choice_dic"]
		
		#ROUND DATA
		main_screen.base_max_card_count = parsed_save["base_max_card_count"]
		main_screen.max_card_count = parsed_save["max_card_count"]
		main_screen.bought_amount = parsed_save["bought_amount"]
		main_screen.game_just_started = parsed_save["game_just_started"]
		main_screen.base_remaining_sells = parsed_save["base_remaining_sells"]
		main_screen.base_remaining_discards = parsed_save["base_remaining_discards"]
		main_screen.start_balance = parsed_save["start_balance"]
		main_screen.total_assets = parsed_save["total_assets"]
		main_screen.gain_percent = parsed_save["gain_percent"]
		main_screen.remaining_sells = parsed_save["remaining_sells"]
		main_screen.remaining_discards = parsed_save["remaining_discards"]
		main_screen.phase_is_buy = parsed_save["phase_is_buy"]
		main_screen.remaining_rare_reroll = parsed_save["remaining_rare_reroll"]
		main_screen.card_modif_mult = parsed_save["card_modif_mult"]
		main_screen.card_modif_add = parsed_save["card_modif_add"]
		
		if parsed_save.has("card_modif_temp"):
			main_screen.card_modif_temp = parsed_save["card_modif_temp"]
		
		#DAY END SHOP
		
		main_screen.perk_buy_cost = parsed_save["perk_buy_cost"]
		
		if parsed_save.has("next_perk_stack"):
			main_screen.next_perk_stack = parsed_save["next_perk_stack"]
		
		if parsed_save.has("base_perk_stack"):
			main_screen.base_perk_stack = parsed_save["base_perk_stack"]
			
		if parsed_save.has("temp_additional_perk_cost"):
			main_screen.temp_additional_perk_cost = parsed_save["temp_additional_perk_cost"]
		
		
		var archive_status = false
		if parsed_save.has("is_archived"):
			archive_status = parsed_save["is_archived"]
		
		if parsed_save["shop_loaded"] == true and archive_status == false:
			main_screen.shop_loaded = parsed_save["shop_loaded"]
			#main_screen.start_day_button.visible = true
			main_screen.start_button_contro.visible = true
			main_screen.button_controls.visible = false
			main_screen.remaining_rare_reroll += 1
			#item 0 to be deleted
			if parsed_save["shopindex1"] != 0:
				if parsed_save.has("pool_index1") == false:
					main_screen.load_day_end_shop(parsed_save["shopindex1"], parsed_save["shopindex2"], parsed_save["shopindex3"], parsed_save["shopindex4"], parsed_save["shopindex5"], parsed_save["shopindex6"], parsed_save["shopindexp1"], parsed_save["shopindexp2"], parsed_save["shopindexp3"], parsed_save["shopindup1"], parsed_save["shopindup2"], parsed_save["shopindup3"], parsed_save["shopindexevent"])
				else:
					main_screen.load_day_end_shop(parsed_save["shopindex1"], parsed_save["shopindex2"], parsed_save["shopindex3"], parsed_save["shopindex4"], parsed_save["shopindex5"], parsed_save["shopindex6"], parsed_save["shopindexp1"], parsed_save["shopindexp2"], parsed_save["shopindexp3"], parsed_save["shopindup1"], parsed_save["shopindup2"], parsed_save["shopindup3"], parsed_save["shopindexevent"], parsed_save["pool_index1"], parsed_save["pool_index2"], parsed_save["shoppillindex1"], parsed_save["shoppillindex2"])
			
			else:	
				main_screen.load_day_end_shop()
			
			if parsed_save.has("posi_birdcard") == true:
				main_screen.end_day_shop.posi_birdcard = parsed_save["posi_birdcard"]
				main_screen.end_day_shop.nega_birdcard = parsed_save["nega_birdcard"]
				
				main_screen.end_day_shop.birdmark_check()
				
				
			if parsed_save.has("shop_perk_cursed") == true:
				
				if parsed_save["shop_perk_cursed"] == true:
					main_screen.end_day_shop.perk_cursed = true
					main_screen.end_day_shop.perk_shop_texture.texture = load("res://Graphics/UI/remakeperkicons/cursed_qmark.png")
					main_screen.end_day_shop.perk_buy_button.self_modulate = Color.hex(0x8685eb)
					main_screen.end_day_shop.conditional_viewer.texture = load("res://Graphics/UI/remakeperkicons/cursed_skill_condition_met.gif")
					main_screen.end_day_shop.cursed_perk_buy_particle.emitting = true
					main_screen.end_day_shop.perk_buy_desc.text = "[center]BUY CURSED UPGRADES"
			
			
			if parsed_save.has("pill1_already_selected") == true:
				main_screen.end_day_shop.pill_button_1.disabled = parsed_save["pill1_already_selected"]
				main_screen.end_day_shop.pill_button_2.disabled = parsed_save["pill2_already_selected"]
				main_screen.end_day_shop.slot_p_1_button.disabled = parsed_save["perk1_already_selected"]
				main_screen.end_day_shop.slot_p_2_button.disabled = parsed_save["perk2_already_selected"]
				
			
			main_screen.end_day_shop.already_upgraded = parsed_save["already_upgraded"]
			
			if parsed_save["shop_path_selected"] == true:
				if parsed_save["select_upgrade_card_dictkey"] != null:
					if main_screen.full_deck.keys().has(parsed_save["select_upgrade_card_dictkey"]):
						main_screen.end_day_shop.select_upgrade_card.mydictkey = parsed_save["select_upgrade_card_dictkey"]
				
				if parsed_save["passive_screen_open"] == true:
					main_screen.end_day_shop.show_passive_selection_screen()
				else:
					main_screen.end_day_shop._on_enter_shop_button_pressed()
				
			elif parsed_save["card_path_selected"] == true:
				main_screen.end_day_shop._on_new_cards_button_pressed()
			
			else:
				if (main_screen.today_rework_day - 1) % 5 != 0:
					main_screen.end_day_shop.shop_slots.visible = false
					main_screen.end_day_shop.mainscreen.start_day_button.disabled = true
					main_screen.end_day_shop.mainscreen.start_day_button_shine.visible = false
					main_screen.end_day_shop.real_shop.visible = false
				
			if main_screen.end_day_shop.real_shop.visible == true:
				if parsed_save["select_upgrade_card_dictkey"] != null and parsed_save["select_upgrade_card_dictkey"] != "":
					main_screen.end_day_shop.select_upgrade_card.mydictkey = parsed_save["select_upgrade_card_dictkey"]
					if main_screen.full_deck.keys().has(parsed_save["select_upgrade_card_dictkey"]):
						main_screen.end_day_shop.select_upgrade_card.stack = main_screen.full_deck[parsed_save["select_upgrade_card_dictkey"]]["stack"]
						main_screen.end_day_shop.select_upgrade_card.level = main_screen.full_deck[parsed_save["select_upgrade_card_dictkey"]]["level"]
						
				if parsed_save["select_upgrade_myindex"] != null and parsed_save["select_upgrade_myindex"] != 0:
					main_screen.end_day_shop.select_upgrade_card.myindex = parsed_save["select_upgrade_myindex"]
					main_screen.end_day_shop.select_upgrade_card.setup_button()
				
				if parsed_save["card_already_upgraded"] == true:
					main_screen.end_day_shop.select_upgrade_card.disabled = true
					main_screen.end_day_shop.upgrade_selected_card_button.disabled = true
					main_screen.end_day_shop.remove_selected_card_button.disabled = true
					main_screen.end_day_shop.remove_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
					main_screen.end_day_shop.upgrade_selected_card_button.modulate = Color(0.5, 0.5, 0.5, 1)
			
			if parsed_save["card_already_selected"] == true:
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
				main_screen.end_day_shop.reroll_shop_button.modulate = Color(0.5, 0.5, 0.5, 1)
				
				if SaveNum.current_char == 3 or main_screen.all_passive_indexes.has(10011) == true or (SaveNum.current_char == 11 and main_screen.cus_can_skip_card_sel == true):
					main_screen.end_day_shop.confirm_panel.modulate = Color(1, 1, 1, 1)
					main_screen.end_day_shop.confirm_shine.visible = true
					main_screen.end_day_shop.confirm_button.disabled = false
					main_screen.end_day_shop.confirm_button.modulate = Color(1, 1, 1, 1)
					
				else:
					main_screen.end_day_shop.confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
					main_screen.end_day_shop.confirm_shine.visible = false
					main_screen.end_day_shop.confirm_button.disabled = true
					main_screen.end_day_shop.confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
					
				main_screen.end_day_shop.buy_perk_button.modulate = Color(0.5, 0.5, 0.5, 1)
				#main_screen.end_day_shop.confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
				
				main_screen.end_day_shop.buy_perk_button.disabled = true
				main_screen.end_day_shop.shop_perk_buy_panel.modulate = Color.DARK_GRAY
				
				main_screen.start_day_button.disabled = false
				#main_screen.start_day_button_shine.visible = true
				
			else:
				if SaveNum.current_char == 3 or main_screen.all_passive_indexes.has(10011) == true or (SaveNum.current_char == 11 and main_screen.cus_can_skip_card_sel == true):
					main_screen.end_day_shop.confirm_panel.modulate = Color(1, 1, 1, 1)
					main_screen.end_day_shop.confirm_shine.visible = true
					main_screen.end_day_shop.confirm_button.disabled = false
					main_screen.end_day_shop.confirm_button.modulate = Color(1, 1, 1, 1)
					
				else:
					main_screen.end_day_shop.confirm_panel.modulate = Color(0.5, 0.5, 0.5, 1)
					main_screen.end_day_shop.confirm_shine.visible = false
					main_screen.end_day_shop.confirm_button.disabled = true
					main_screen.end_day_shop.confirm_button.modulate = Color(0.5, 0.5, 0.5, 1)
					
			if parsed_save["event_already_selected"] == true:
				main_screen.end_day_shop.weekly_event.visible = false
				main_screen.end_day_shop.confirm_event_button.disabled = true
				main_screen.end_day_shop.reroll_event_button.disabled = true
				main_screen.end_day_shop.slot_event_texture.modulate = Color.hex(0xffffff7f)
				main_screen.end_day_shop.event_already_sel = true
				
				var pool_sel_array = [2,4]
				
				if parsed_save["pool_already_sel"] == false:
					if main_screen.id_pool.size() == 3 or main_screen.portrait_id == 7 or (main_screen.cus_all_pool == true):
						main_screen.end_day_shop.load_card_pool_selection()
						
						if main_screen.portrait_id == 7 or (main_screen.cus_all_pool == true):
							main_screen.end_day_shop.glitch_setup_pool()
						
					else:
						main_screen.end_day_shop.load_delete_pool_screen()
		
#					if (int(main_screen.today_rework_week)%2 == 0):# and pool_sel_array.has(main_screen.today_rework_week):
#						print("POOL REWORK WEEK", main_screen.today_rework_week)
#						main_screen.end_day_shop.load_delete_pool_screen()
#					else:
#						print("POOL REWORK WEEK", main_screen.today_rework_week)
#						main_screen.end_day_shop.load_card_pool_selection()
				else:
					print("POOL REWORK WEEK", main_screen.today_rework_week)
					main_screen.end_day_shop.pool_already_sel = true
				
			main_screen.end_day_shop.reroll_cost = parsed_save["reroll_cost"]
			
			if parsed_save.has("realshop_reroll_cost") == true:
				main_screen.end_day_shop.realshop_reroll_cost = parsed_save["realshop_reroll_cost"]
			
		else:
			#main_screen.start_day_button.visible = false
			if main_screen.queued_skills.get_child(0).myindex != null:
				main_screen.start_button_contro.visible = false
				main_screen.button_controls.visible = true
			else:
				main_screen.start_button_contro.visible = true
				main_screen.button_controls.visible = false
				
			main_screen.buy_queued_button.disabled = false
			main_screen.buy_queued_button.modulate = Color(1, 1, 1, 1)
			main_screen.discard_queued_button.disabled = false
			main_screen.skip_round_button.disabled = false
			main_screen.skip_round_button.modulate = Color(1, 1, 1, 1)
			main_screen.short_queued_button.disabled = false
			main_screen.short_queued_button.modulate = Color(1,1,1,1)
			
			
			main_screen.hand_mode_norm = true
			main_screen.move_mode_button.disabled = false
			main_screen.remove_mode_button.disabled = false
			main_screen.merge_mode_button.disabled = false
		#ETC
		
		
		
		
		main_screen.lev_stack = parsed_save["lev_stack"]
		main_screen.share_stack = parsed_save["share_stack"]
		main_screen.asset_modifier = parsed_save["asset_modifier"]
		main_screen.day_start_grand_total = parsed_save["balance"]
		if parsed_save["balance"] == -404.404404:
			main_screen.day_start_grand_total = INF
		main_screen.tokens = parsed_save["tokens"]
		
		if parsed_save.has("cards_selected_prevday"):
			main_screen.cards_selected_prevday = parsed_save["cards_selected_prevday"]
		
		if parsed_save.has("marked_slot_2058"):
			main_screen.marked_slot_2058 = parsed_save["marked_slot_2058"]
			
		main_screen.base_token_reward = parsed_save["base_token_reward"]
		main_screen.base_lev_stack = parsed_save["base_lev_stack"]
		main_screen.base_share_stack = parsed_save["base_share_stack"]
		main_screen.last_used_skill = parsed_save["last_used_skill"]
		main_screen.start_reroll_cost = parsed_save["start_reroll_cost"]
		main_screen.rare_reroll_cost = parsed_save["rare_reroll_cost"]
		
		if parsed_save.has("max_token_interest"):
			main_screen.max_token_interest = parsed_save["max_token_interest"]
		
		main_screen.rare_shop_chance = parsed_save["rare_shop_chance"]
		
		if parsed_save.has("cursed_shop_chance"):
			main_screen.cursed_shop_chance = parsed_save["cursed_shop_chance"]
	
		main_screen.base_hand_modify_cost = parsed_save["base_hand_modify_cost"]
		main_screen.hand_modify_cost = parsed_save["hand_modify_cost"]
		main_screen.negative_buy_limit = parsed_save["negative_buy_limit"]
			
		main_screen.short_sell_is = parsed_save["short_sell_is"]
		main_screen.short_sell_lev = parsed_save["short_sell_lev"]
		
		main_screen.card_removal_cost = parsed_save["card_removal_cost"]
		main_screen.card_upgrade_cost = parsed_save["card_upgrade_cost"]
		
		if parsed_save.has("pill_buy_cost"):
			main_screen.pill_buy_cost = parsed_save["pill_buy_cost"]
		
		main_screen.min_cards_for_combo = parsed_save["min_cards_for_combo"]
		main_screen.skip_reward = parsed_save["skip_reward"]
		main_screen.trade_reward = parsed_save["trade_reward"]
		
		main_screen.monkey_add = parsed_save["monkey_add"]
		main_screen.monkey_mult = parsed_save["monkey_mult"]
		
		main_screen.base_skill_repeat_count = parsed_save["base_skill_repeat_count"]
		main_screen.sell_enabled = parsed_save["sell_enabled"]
		
		
		if parsed_save.has("opening_price"):
			main_screen.opening_price = parsed_save["opening_price"]
			main_screen.week_start_price = parsed_save["week_start_price"]
			main_screen.shorts_spawned_count = parsed_save["shorts_spawned_count"]
			main_screen.add_count = parsed_save["add_count"]
		
		if parsed_save.has("rot_cost"):
			main_screen.rot_cost = parsed_save["rot_cost"]
			main_screen.free_hand_modif = parsed_save["free_hand_modif"]
		
		if parsed_save["shop_loaded"] == true and archive_status == false:
			main_screen.end_day_shop.card_upgrade_cost_text.text = "[center]" + str(parsed_save["card_upgrade_cost"]) + " TOKENS"
			main_screen.end_day_shop.card_remove_cost_text.text = "[center]" + str(parsed_save["card_removal_cost"]) + " TOKENS"
			
			if main_screen.temp_additional_perk_cost == 0:
				main_screen.end_day_shop.perk_price_text.text = "[center]" + str(main_screen.perk_buy_cost) + tr(" TOKENS")
			else:
				main_screen.end_day_shop.perk_price_text.text = "[center][color=red]" + str(main_screen.perk_buy_cost + main_screen.temp_additional_perk_cost) + tr("[/color] TOKENS")
			
			if parsed_save.has("pill_buy_cost"):
				main_screen.end_day_shop.pill_price_1.text = tr("[center]xxx TOKENS")
				main_screen.end_day_shop.pill_price_1.text = main_screen.end_day_shop.pill_price_1.text.replace("xxx", str(main_screen.pill_buy_cost))
				main_screen.end_day_shop.pill_price_2.text = tr("[center]xxx TOKENS")
				main_screen.end_day_shop.pill_price_2.text = main_screen.end_day_shop.pill_price_2.text.replace("xxx", str(main_screen.pill_buy_cost))
	
		
		
		main_screen.stock_list.visible = true
		
		actual_load()
		
	else:
		
		main_screen.portrait_id = SaveNum.current_char
		PassiveDic.event_pool = PassiveDic.all_event_pool.duplicate()
		
		if SaveNum.current_char == 2 or SaveNum.current_char == 9 or (SaveNum.current_char == 11 and SaveNum.cus_short_sell == true):
			PassiveDic.event_pool.erase("10001") 
		
		
					
			
		main_screen.profile_pic.texture = load("res://Graphics/Portraits/TempPort" + str(SaveNum.current_char) + ".png")
		
		if SaveNum.current_char != 11 and SaveNum.current_char != 8:
			main_screen.id_pool = SaveNum.prof_names[SaveNum.current_char]["starting_pool"]
		
		elif SaveNum.current_char == 8:
			main_screen.id_pool = SaveNum.prof_names[SaveNum.current_char]["starting_pool"]
			
			var all_pool = ItemDic.type_pool.duplicate(true)
			
			all_pool.erase("8")
			
			var target1 = all_pool.pick_random()
			
			main_screen.id_pool += [int(target1)]
			all_pool.erase(target1)
			
			var target2 = all_pool.pick_random()
			
			main_screen.id_pool += [int(target2)]
			all_pool.erase(target2)
			
			
		else:
			if SaveNum.cus_all_pool == false:
				var all_types : Dictionary
				var counter_dic : Dictionary
				var inst_count = -1
				var first_type : Dictionary = {[0]: -1}
				var second_type : Dictionary = {[1]: -1}
				var third_type : Dictionary = {[2]: -1}
				
				for x in SaveNum.custom_deck:
					var id = SaveNum.custom_deck[x]["index"]
					
					if all_types.has(ItemDic.norm_items[str(id)]["id"]):
						all_types[ItemDic.norm_items[str(id)]["id"]] += 1
					else:
						all_types[ItemDic.norm_items[str(id)]["id"]] = 1
					
				
				for xx in all_types:
					if all_types[xx] > first_type[first_type.keys()[0]]:
						
						if xx != first_type.keys()[0]:
							third_type.clear()
							third_type[second_type.keys()[0]] = second_type[second_type.keys()[0]]
							
							second_type.clear()
							second_type[first_type.keys()[0]] = first_type[first_type.keys()[0]]
							
							
						first_type.clear()
						first_type[xx] = all_types[xx]
						
					elif all_types[xx] > second_type[second_type.keys()[0]]:
						
						if xx != second_type.keys()[0]:
							third_type.clear()
							third_type[second_type.keys()[0]] = second_type[second_type.keys()[0]]
						
						second_type.clear()
						second_type[xx] = all_types[xx]
						
					elif all_types[xx] > third_type[third_type.keys()[0]]:
						third_type.clear()
						third_type[xx] = all_types[xx]
				
				main_screen.id_pool.clear()
				
				main_screen.id_pool += first_type.keys()[0]
				main_screen.id_pool += second_type.keys()[0]
				main_screen.id_pool += third_type.keys()[0]
			
			else:
				main_screen.id_pool = SaveNum.prof_names[7]["starting_pool"]
			
		
		#main_screen.rebuild_pool()
		
		if SaveNum.tutorial_enabled == true:
			main_screen.full_deck = SaveNum.deck_tuto.duplicate(true)
			
			
		else:
			if SaveNum.current_char != 11:
				main_screen.full_deck = SaveNum.get("deck_" + str(SaveNum.current_char)).duplicate(true)
			else:
				main_screen.full_deck = SaveNum.custom_deck.duplicate(true)
				
			for x in main_screen.full_deck.keys():
				if main_screen.full_deck[x]["index"] == 1157:
					var rare_pool = [113,1105,1111,1117,1155,2127,1128,1129,1130,1137,1142,1147,1152,1158,1159,1160,1161,1162,1163,1164,1165,1166] 
					var target = rare_pool.pick_random()
					main_screen.full_deck[x]["index"] = target
					
					main_screen.full_deck[x]["stack"] = ItemDic.norm_items[str(target)]["start_stack"]
					
				elif main_screen.full_deck[x]["index"] == 2155:
					var rare_pool = [213,1106,2112,2116,2120,2126,2128,2129,2130,2137,2142,2147,2152,2156,2157,2158,2159,2160,2161,2162,2163,2164] 
					var target = rare_pool.pick_random()
					main_screen.full_deck[x]["index"] = target
					main_screen.full_deck[x]["stack"] = ItemDic.norm_items[str(target)]["start_stack"]
					
				
				elif main_screen.full_deck[x]["index"] == 1167:
					var target
					if main_screen.rare_shop_chance < randi_range(1,100):
						target = int(ItemDic.norm_posi_pool.pick_random())
					elif randi_range(1,6) != 1:
						target = int(ItemDic.rare_posi_pool.pick_random())
					else:
						target = int(ItemDic.legend_posi_pool.pick_random())
					
					main_screen.full_deck[x]["index"] = target
					
					main_screen.full_deck[x]["stack"] = ItemDic.norm_items[str(target)]["start_stack"]
				
				elif main_screen.full_deck[x]["index"] == 2165:
					var target
					if main_screen.rare_shop_chance < randi_range(1,100):
						target = int(ItemDic.norm_nega_pool.pick_random())
					elif randi_range(1,6) != 1:
						target = int(ItemDic.rare_nega_pool.pick_random())
					else:
						target = int(ItemDic.legend_nega_pool.pick_random())
					
					main_screen.full_deck[x]["index"] = target
					main_screen.full_deck[x]["stack"] = ItemDic.norm_items[str(target)]["start_stack"]
		
		var xxx = "0"
		var current_passive_button : MyPassiveButton
		var passive_dic #= SaveNum.get("passives_" + str(SaveNum.current_char)).duplicate()
		
		if SaveNum.current_char != 11:
			passive_dic = SaveNum.get("passives_" + str(SaveNum.current_char)).duplicate()
			
		else:
			passive_dic = SaveNum.custom_passives.duplicate()
		
		var prev_perk_id = 0
		
		for x in passive_dic.keys():#.size():
			main_screen.add_new_passive_button(passive_dic[x]["id"], false)
			if prev_perk_id != passive_dic[x]["id"]:
				current_passive_button = main_screen.all_passive_buttons[int(xxx)]
				
				current_passive_button.stack = passive_dic[x]["stack"]
				current_passive_button.alt_stack = passive_dic[x]["alt_stack"]
				

				xxx = str(int(xxx) + 1)
			
			prev_perk_id = passive_dic[x]["id"]
		
		
		main_screen.tutorial_enabled = SaveNum.tutorial_enabled
		main_screen.difficulty = SaveNum.difficulty
		
		if main_screen.difficulty == -1:
			
			main_screen.week_due_debt = 1300
			
		
		if SaveNum.current_char == 11:
			main_screen.cus_early_week_debt_mult = SaveNum.cus_early_week_debt_mult
			main_screen.cus_week_debt_mult = SaveNum.cus_week_debt_mult
			main_screen.cus_all_pool = SaveNum.cus_all_pool
			main_screen.cus_can_skip_card_sel = SaveNum.cus_can_skip_card_sel
			main_screen.cus_stacking_balance = SaveNum.cus_stacking_balance
			main_screen.cus_fluid_target_based_on_balance = SaveNum.cus_fluid_target_based_on_balance
			main_screen.cus_deduct_balance = SaveNum.cus_deduct_balance
			main_screen.cus_short_sell = SaveNum.cus_short_sell
		
		
		
		main_screen.add_new_stock()
		
		main_screen.refresh_visible_stocks()
		
		
		
		#UPDATE COLLECTION STATUS
		
		if FileAccess.file_exists("user://savegame0.save") == true:
			
			var global_save_data = FileAccess.open("user://savegame0.save", FileAccess.READ_WRITE)
			#ResourceSaver.save(global_save_data, "user://savegame0.tres")
			
			
			var global_parsed_save = JSON.parse_string(global_save_data.get_as_text())
			
			global_save_data.close()
			
			for x in main_screen.full_deck:
				if global_parsed_save["seen_cards"].has(int(main_screen.full_deck[x]["index"])) == false:
					global_parsed_save["seen_cards"] += [int(main_screen.full_deck[x]["index"])]
			
			for x in main_screen.all_passive_indexes:
				if global_parsed_save["seen_perks"].has(int(x)) == false:
					global_parsed_save["seen_perks"] += [int(x)]
			
			var jsonstring = JSON.stringify(global_parsed_save)

			var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)  # Clears file
			save_file.store_string(jsonstring)  # Writes your clean JSON
			save_file.close()
	
	
	main_screen.saveload_finished = true


func actual_load():
	if FileAccess.file_exists("user://save" + str(current_save_num) + "/savejson" + str(current_save_num) + ".save"):
		
		var savefile = FileAccess.open("user://save" + str(current_save_num) + "/savejson" + str(current_save_num) + ".save", FileAccess.READ)
		
		var parsed_save = JSON.parse_string(savefile.get_as_text())
		
		savefile.close()
		
		#print("///ACTUAL LOAD", parsed_save["tutorial_enabled"])


#RAN ON GAME LOAD
#DEDUCT IN-GAME VARIABLES, AND ADD THEM WHEN LEAVING

func load_global():
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.save") == false:
		global_save_data = global_save.new()
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")


		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)	
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		var testsavedata = {
			"tutorial_complete": global_save_data.tutorial_complete,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			}
				
		var jsonstring = JSON.stringify(testsavedata)

		save_file.store_line(jsonstring)
		
		save_file.close()
	else:
		pass
		#global_save_data = SafeResourceLoader.load("user://savegame0.tres") as global_save

	#ResourceSaver.save(global_save_data, "user://savegame0.tres")	



func save_global():
	
	var global_save_data : global_save
	
	if FileAccess.file_exists("user://savegame0.save") == false:
		global_save_data = global_save.new()
		#ResourceSaver.save(global_save_data, "user://savegame0.tres")


		var save_file = FileAccess.open("user://savegame0.save", FileAccess.WRITE)	
		var parsed_save = JSON.parse_string(global_save_data.get_as_text())
		
		var testsavedata = {
			"tutorial_complete": global_save_data.tutorial_complete,
			"game_count": global_save_data.game_count,
			"win_rate": global_save_data.win_rate,
			"lose_count": global_save_data.lose_count,
			"win_count": global_save_data.win_count,
			}
				
		var jsonstring = JSON.stringify(testsavedata)

		save_file.store_line(jsonstring)
		save_file.close()
	else:
		pass
		#global_save_data = SafeResourceLoader.load("user://savegame0.tres") as global_save

	#ResourceSaver.save(global_save_data, "user://savegame0.tres")	
