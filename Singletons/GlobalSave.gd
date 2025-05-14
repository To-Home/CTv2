extends Resource
class_name global_save



#TUTORIAL
@export var tutorial_complete = false


#GENERAL
@export var game_count: int = 0
@export var win_rate: float = 0.0

@export var spawned_stock_count : int = 0

func update_win_rate():
	win_rate = win_count/ game_count

@export var trade_count: int = 0
@export var trade_amount: int = 0

#HIGH SCORES
@export var biggest_profit : int
@export var highest_return : float
@export var highest_total_value : int
@export var highest_level : int
@export var highest_age : int


#HIDDEN
@export var lose_count: int = 0



#VICTORY RELATED
@export var win_count: float = 0
@export var mill_win: int = 0
@export var guru_win: int = 0
@export var superhuman_win: int = 0
@export var survivor_win : int = 0

#HIDDEN
@export var trusted_win: int = 0
@export var hypergrowth_win: int = 0
@export var alien_win: int = 0
@export var history_win : int = 0



