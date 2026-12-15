extends Resource
class_name SaveLoader

#TUTORIAL
@export var tutorial_enabled = false

#ALT START
@export var alt_start_current_step = 0

#DIFFICULTY
@export var difficulty = 0


#BALANCE RELATED
@export var balance: float


@export var total_value : int
@export var prev_total_value : int
@export var phase_start_value : float


@export var today_value_change : float



#PLAYER STAT RELATED
@export var health: int
@export var sanity: int
@export var reputation: int
@export var excitement: int

@export var max_health: int
@export var max_sanity: int
@export var max_reputation: int
@export var max_excitement: int

@export var level: int
@export var experience: int
@export var experience_mult : float
@export var required_exp: int

@export var active_skills: Array
@export var max_skill_reroll_count : int
@export var skill_reroll_count : int


@export var love_level: int
@export var home_level: int
@export var car_level: int
@export var job_level: int

@export var health_modifier: int
@export var reputation_modifier: int
@export var excitement_modifier: int
@export var sanity_modifier: int

#SETTING RELATED
@export var phase: int
@export var phase_2_onready : bool
@export var day: int
@export var month: int
@export var age: int

@export var today_rework_day : int
@export var victory_day : int
@export var today_rework_week : int
@export var today_hour : int
@export var today_minute : int
@export var day_end_hour : int

@export var start_tick : int
@export var remaining_tick : float
@export var temp_tick : int

@export var total_play_time : float

#INFLATION RELATED
@export var age_effects_updated : bool
@export var inflation = 0
@export var all_stat_modifier = 0

@export var camera_pos: Vector2

#STOCK RELATED
@export var stock_data : Dictionary
@export var stocktooltip_dic : Dictionary
@export var alt_data : float

#EVENTS RELATED
@export var events_data : Dictionary
@export var last_mail_month = 0
@export var new_year_event : bool

#SHOP RELATED
@export var bought_array: Array[int]


#STATS RELATED

@export var game_count: int = 0

@export var trade_count: int = 0
@export var trade_amount: int = 0


#CHAR RELATED

@export var portrait_id : int = 0



#TIME RELATED

@export var playtime_sec : int = 0
@export var playtime_min : int = 0
@export var playtime_hr : int = 0

@export var playtime_total : String = "0:00"




#LOAN RELATED


@export var loan_limit = 10000
@export var loan_limit_mult = 1

@export var loaned_amount = 0

@export var on_loan = false

@export var loan_dur = 0
@export var loan_interest: float = 1.0
@export var applied_loan_interest: float = 1.0


#OBJ RELATED

@export var on_bonus : bool
@export var bonus_goal : int
@export var bonus_reward : int
@export var bonus_reward_mult : float
@export var goal_reached : bool


#LEVERAGE RELATED

@export var leverage_rate : float
@export var leverage_level : int


#EXTRA VARIABLES FOR SKILL AND EVENT

@export var shorts_enabled = false
@export var sixth_sense_enabled = false
@export var sixth_sense_value = 5 #LOWER THE BETTER
@export var rush_skill_enabled = false
@export var crit_counter : int
@export var second_wind_enabled = false
@export var second_wind_month = 0
@export var second_wind_year = 0
@export var second_wind_distance = 3

@export var skill_bullet_dodge_rate = 0.2
@export var insider_rate = 0.2

@export var luck : float = 0
@export var discount_rate : float = 1.0

@export var max_stock_current : int = 0

@export var expense : int = 0
@export var income : int = 0

@export var buffed_count = 0

@export var daily_excitement_modifier : int = 0
@export var buy_stock_sanity_modifier : int = 0


@export var skill_bullet_dodge_1_enabled : bool = false
@export var insider_1_enabled: bool = false


@export var remaining_full_charge_count : int = 3


@export var track_ownership_dur = false
@export var specialist_enabled = false
@export var stability_enabled = false

@export var dividend_mult = 1
@export var income_mult = 1

@export var add_income = 0

@export var skill_volatile = false
@export var skill_volatile_rate = 0.2

@export var consilience = false

@export var time_slip_mult = 1

@export var objective_mult = 1


@export var profit_health_boost = 0
@export var profit_health_boost_month = 0
@export var profit_health_boost_year = 0

@export var profit_sanity_boost = 0
@export var profit_sanity_boost_month = 0
@export var profit_sanity_boost_year = 0

@export var profit_reputation_boost = 0
@export var profit_reputation_boost_month = 0
@export var profit_reputation_boost_year = 0

@export var profit_excitement_boost = 0
@export var profit_excitement_boost_month = 0
@export var profit_excitement_boost_year = 0

@export var profit_income_boost = 0
@export var profit_income_boost_month = 0
@export var profit_income_boost_year = 0


#OBJECTIVE

@export var year_objective_amount = 0
@export var year_objective_percent = 0
@export var year_objective_reward = 0
@export var year_objective_penalty = 0

#UPGRADES

@export var sp = 0


@export var loanlimit_lv = 1
@export var loanlimit_lv_max = 10

@export var reroll_lv = 0
@export var reroll_lv_max = 3

@export var health_lv = 1
@export var health_lv_max = 20

@export var sanity_lv = 1
@export var sanity_lv_max = 20

@export var reputation_lv = 1
@export var reputation_lv_max = 20

@export var excitement_lv = 1
@export var excitement_lv_max = 20



@export var luck_lv = 1
@export var luck_lv_max = 5

@export var income_lv = 1
@export var income_lv_max = 10

@export var deflation_lv = 1
@export var deflation_lv_max = 10000

@export var charge_lv = 1
@export var charge_lv_max = 100000



#ROUND STAT

@export var game_just_started = true
@export var bought_amount : float
@export var base_remaining_sells : int
@export var base_remaining_discards : int
@export var start_balance : int
@export var total_assets : float
@export var gain_percent : float
@export var remaining_sells : int
@export var remaining_discards : int
@export var phase_is_buy : bool
@export var remaining_rare_reroll : int
@export var base_max_card_count : int
@export var max_card_count : int
@export var card_modif_mult : float
@export var card_modif_add : float
@export var card_modif_temp : float

#DAY END SHOP
@export var start_pool : bool
@export var shop_loaded: bool
@export var already_upgraded : bool
@export var shopindex1 : int
@export var shopindex2 : int
@export var shopindex3 : int
@export var shopindex4 : int
@export var shopindex5 : int
@export var shopindex6 : int
@export var shop_perk_cursed : bool
@export var shoppillindex1 : int
@export var shoppillindex2 : int
@export var shopindexp1 : int
@export var shopindexp2 : int
@export var shopindexp3 : int
@export var shopindexevent : int
@export var shopindup1 : int
@export var shopindup2 : int
@export var shopindup3 : int
@export var posi_birdcard : int
@export var nega_birdcard : int
@export var pool_index1 : String
@export var pool_index2 : String

@export var reroll_cost : int
@export var realshop_reroll_cost : int

@export var pill1_already_selected : bool
@export var pill2_already_selected : bool

@export var perk1_already_selected : bool
@export var perk2_already_selected : bool

@export var card_already_selected : bool
@export var event_already_selected : bool
@export var pool_already_sel : bool
@export var shop_path_selected : bool
@export var card_path_selected : bool
@export var passive_screen_open : bool

@export var select_upgrade_card_dictkey : String
@export var select_upgrade_myindex : int
@export var card_already_upgraded : bool


#TARGET
@export var week_due_debt: float
@export var early_week_debt_mult: float = 1.0
@export var week_debt_mult: float = 1.0
#DECK
@export var full_deck : Dictionary
@export var current_remaining_deck : Dictionary
@export var current_trash_deck : Dictionary
@export var current_hand : Dictionary

#ACTIVE SKILLS
@export var character_skill_id : int

@export var all_skill_buttons : Array[MySkillButton]
@export var all_skill_indexes : Array
@export var all_skill_dickeys : Array
@export var skill_slot : int
@export var active_skills_data : Dictionary

@export var prev_played_cards : Array


#PASSIVE SKILLS
@export var all_passive_buttons : Array[MyPassiveButton]
@export var all_passive_indexes : Array
@export var passive_slot : int
@export var passive_data : Dictionary
@export var prev_event_index : Array[int]

#PERK AND PILL

@export var all_perk_indexes : Array
@export var max_perk : int
@export var all_pill_indexes : Array
@export var max_pill : int
@export var perk_cd : int
@export var next_perk_cd : int
@export var pill_sell_price : int

#STOCK CHOICE
@export var div_min : int
@export var div_max : int
@export var color1 : String
@export var color2 : String
@export var color3 : String
@export var stock_choice_dic : Dictionary


#TYPE VARS
@export var monkey_add: float
@export var monkey_mult: float


#ETC
@export var marked_slot_2058 : int
@export var cards_selected_prevday : int
@export var bonus: int
@export var lev_stack : float
@export var share_stack : int
@export var asset_modifier : int

@export var tokens: float
@export var base_token_reward : int
@export var max_token_interest: int
@export var base_lev_stack : float
@export var base_share_stack : int
@export var day_start_grand_total : float
@export var last_used_skill : int
@export var start_reroll_cost : int
@export var rare_reroll_cost : int

@export var rare_shop_chance : int
@export var cursed_shop_chance : float
@export var base_hand_modify_cost : int
@export var hand_modify_cost : int

@export var negative_buy_limit : int
@export var short_sell_is : int
@export var short_sell_lev: float

@export var card_removal_cost : int
@export var card_upgrade_cost : int
@export var perk_buy_cost : int
@export var pill_buy_cost : int
@export var temp_additional_perk_cost : int
@export var min_cards_for_combo : int
@export var next_perk_stack : int
@export var base_perk_stack : int

@export var skip_reward : int
@export var trade_reward : int

@export var base_skill_repeat_count : int

@export var sell_enabled : int

@export var opening_price : float
@export var week_start_price : float
@export var shorts_spawned_count : int

@export var add_count : int


@export var seperator_days = []

@export var id_pool : Array

@export var type_pool : Array

@export var rot_cost = 0

@export var free_hand_modif = 0

#CUSTOM OPTIONS
@export var cus_early_week_debt_mult = 0
@export var cus_week_debt_mult = 0

@export var cus_all_pool = false

@export var cus_can_skip_card_sel = false

@export var cus_stacking_balance = false
@export var cus_fluid_target_based_on_balance = false
@export var cus_deduct_balance = false

@export var cus_short_sell = false

### ARCHIVE RELATED
@export var game_over_triggered : bool
@export var has_won : bool
@export var is_endless : bool
@export var is_archived : bool
@export var archive_id : int
@export var cur_version : String
