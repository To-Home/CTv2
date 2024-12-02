extends ColorRect

class_name forum_post


@onready var post_writer = $PostWriter
@onready var post_time = $PostTime
@onready var post_desc = $PostDesc


var forum_node : forum

var poster_index : String

func _on_post_load_button_pressed():
	forum_node.show_user_info(self)


func gen_post_desc(target_stock : stock, real_post: bool, change_percent : int, is_shitpost : bool, time_hr : int) -> String:
	
	var final_return : String
	
	if real_post == true:
		if is_shitpost == false:
			#SENTENCE 1
			# STOCK X [IS GOING TO DO] EVENT Y.
			final_return += str(target_stock.symbol)
			final_return += norm_post_desc_pool_prefix.pick_random()
			final_return += target_stock.current_event
			
			final_return += "\n"
			
			#SENTENCE 2
			# PRICE WILL IN/DECREASE WITH X TIME.
			if change_percent > 0:
				final_return += change_size_tag(change_percent)
				final_return += norm_post_desc_pool_positive.pick_random()
				final_return += str(time_hr)
				if time_hr <= 1:
					final_return += " hour."
				else:
					final_return += " hours."
					
					
			elif change_percent < 0:
				final_return += change_size_tag(change_percent)
				final_return += norm_post_desc_pool_negative.pick_random()
				final_return += str(time_hr)
				if time_hr <= 1:
					final_return += " hour."
				else:
					final_return += " hours."
			
		
		
	return final_return


func change_size_tag(change_percent: int) -> String:
		
	if change_percent < 5 and change_percent > -5:
		return norm_post_desc_pool_change_size[0]
	
	elif change_percent < 10 and change_percent > -10:
		return norm_post_desc_pool_change_size[1]
		
	elif change_percent < 15 and change_percent > -15:
		return norm_post_desc_pool_change_size[2]
		
	else:
		return norm_post_desc_pool_change_size[3]
	
	
	
var norm_post_desc_pool_prefix: Array = [
	" is planning to do ",
	" will release their plan on ",
	" will release articles on ",
	" will gain interest from insiders with "
]

var norm_post_desc_pool_change_size: Array = [
	"MASSIVE ",
	"BIG ",
	"SOME ",
	"MINOR "
]

var norm_post_desc_pool_positive: Array = [
	"price change expected within ",
	"[color=green]gain[/color] will happen in about ",
	"[color=green]rise[/color] upcoming in about ",
	"[color=green]positive gain[/color] expected in about ",
	
	#SOME CAN BE UNCLEAR IN DIRECTION
	"volatility expected in about ",
	"change in price is expected within "
]

var norm_post_desc_pool_negative: Array = [
	"price change expected within ",
	"[color=firebrick]drop[/color] will happen in about ",
	"[color=firebrick]fall[/color] upcoming in about ",
	"[color=firebrick]negative change[/color] is expected in about ",
	
	#SOME CAN BE UNCLEAR IN DIRECTION
	"volatility expected in about ",
	"change in price is expected within "
]
