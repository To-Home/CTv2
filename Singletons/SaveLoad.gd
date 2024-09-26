extends Resource
class_name SaveLoader

#BALANCE RELATED
@export var balance: float


@export var total_value : int
@export var prev_total_value : int
@export var phase_start_value : int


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
@export var required_exp: int

@export var active_skills: Array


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

#INFLATION RELATED
@export var age_effects_updated : bool
@export var inflation = 0
@export var all_stat_modifier = 0

@export var camera_pos: Vector2

#STOCK RELATED
@export var stock_data : Dictionary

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

#EXTRA VARIABLES FOR SKILL AND EVENT

@export var max_stock_current : int = 0

@export var expense : int = 0
@export var income : int = 0

@export var buffed_count = 0

@export var daily_excitement_modifier : int = 0
@export var buy_stock_sanity_modifier : int = 0


@export var skill_bullet_dodge_1_enabled : bool = false
@export var insider_1_enabled: bool = false

