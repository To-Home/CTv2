extends Resource
class_name global_settings


#SETTINGS

#@export var screen_res : Vector2 = Vector2(1280, 720)
@export var screen_res_x : int = 1600
@export var screen_res_y : int = 900

@export var lang = "en"

@export var master_vol : int = 50
@export var sfx_vol : int = 50
@export var bgm_vol : int = 50

@export var game_speed : int = 1

@export var fullscreen : bool = true
@export var filter : bool = true
@export var fov : bool = true
@export var resizable_window : bool = true
@export var glow : bool = true

@export var mouse_move : bool = true

@export var screenshake : bool = true
@export var flash : bool = true

@export var noise : bool = true
@export var big_tooltip : bool = false

@export var queued_time_mult : float = 1

@export var card_popup : bool = true
@export var modify_reset : bool = false
@export var confirm_action : bool = true

@export var advanced_chart_options: bool = false
@export var day_separator: bool = true

@export var desaturate : bool = false



@export var positive_candle_color_new = Color.GREEN.to_html()
@export var negative_candle_color_new = Color.FIREBRICK.to_html()


@export var old_bgm = false
