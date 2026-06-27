extends Control


@export var start_screen : Node



# Called when the node enters the scene tree for the first time.
func _ready():
	setup_buttons()



@onready var tooltip = $Tooltip
@onready var control = $Tooltip/Control
@onready var tuto_message_frame = $Tooltip/Control/TutoMessageFrame
@onready var desc = $Tooltip/Control/TutoMessageFrame/Desc
@onready var desc_frame = $Tooltip/Control/TutoMessageFrame/Desc/DescFrame
@onready var tooltip_desc = $Tooltip/Control/TutoMessageFrame/Desc/DescFrame/TooltipDesc
@onready var tooltip_arrow = $Tooltip/Control/TutoMessageFrame/tooltipArrow


func show_tooltip(desc: String, newposition: Vector2):
	tooltip.global_position = newposition
	tooltip.global_position.x += 1.5
	tooltip.global_position.y += 10
	
	tooltip_desc.text = desc
	
	tooltip_desc.text = await start_screen.wrap_text(tooltip_desc)
	
	tooltip.visible = true
	
	desc_frame.size.y = tooltip_desc.get_content_height() + 10
	tuto_message_frame.size.y = tooltip_desc.get_content_height() + 22
	
	
	tuto_message_frame.position.y = 0 - (tuto_message_frame.size.y + 35)
	tooltip_arrow.position.y = (tuto_message_frame.size.y)




@onready var cus_all_pool_button = $CusAllPools/CusAllPoolButton
@onready var cus_can_skip_button_button = $CusCanSkipCardSel/CusCanSkipButtonButton
@onready var cus_stacking_balance_button = $CusStackingBalance/CusStackingBalanceButton
@onready var cus_fluid_target_button = $CusFluidTarget/CusFluidTargetButton
@onready var cus_deduct_balance_button = $CusDeductBalance/CusDeductBalanceButton
@onready var target_early_slider = $TargetModiEarly/TargetEarlySlider
@onready var target_early_slider_button_plus = $TargetModiEarly/TargetEarlySlider/TargetEarlySliderButtonPlus
@onready var target_early_slider_button_minus = $TargetModiEarly/TargetEarlySlider/TargetEarlySliderButtonMinus
@onready var target_modi_slider = $TargetModiBase/TargetModiSlider
@onready var target_modi_button_plus = $TargetModiBase/TargetModiSlider/TargetModiButtonPlus
@onready var target_modi_button_minus = $TargetModiBase/TargetModiSlider/TargetModiButtonMinus



func setup_buttons():
	if SaveNum.cus_all_pool == true:
		cus_all_pool_button.button_pressed = true
	else:
		cus_all_pool_button.button_pressed = false
	
	if SaveNum.cus_short_sell == true:
		cus_short_button.button_pressed = true
	else:
		cus_short_button.button_pressed = false
	
	if SaveNum.cus_can_skip_card_sel == true:
		cus_can_skip_button_button.button_pressed = true
	else:
		cus_can_skip_button_button.button_pressed = false
	
	if SaveNum.cus_stacking_balance == true:
		cus_stacking_balance_button.button_pressed = true
		cus_fluid_target_button.disabled = false
		cus_deduct_balance_button.disabled = false
		cus_fluid_target.modulate = Color(1,1,1,1)
		cus_deduct_balance.modulate = Color(1,1,1,1)
		
	else:
		cus_stacking_balance_button.button_pressed = false
		cus_fluid_target_button.disabled = true
		cus_deduct_balance_button.disabled = true
		cus_fluid_target.modulate = Color(0.5,0.5,0.5,1)
		cus_deduct_balance.modulate = Color(0.5,0.5,0.5,1)
	
	if SaveNum.cus_fluid_target_based_on_balance == true:
		cus_fluid_target_button.button_pressed = true
	else:
		cus_fluid_target_button.button_pressed = false
	
	if SaveNum.cus_deduct_balance == true:
		cus_deduct_balance_button.button_pressed = true
	else:
		cus_deduct_balance_button.button_pressed = false
	
	target_early_slider.value = SaveNum.cus_early_week_debt_mult
	target_modi_slider.value = SaveNum.cus_week_debt_mult
	
	if target_early_slider.value >= 0:
		target_early_text.text = "[right]+" + str(target_early_slider.value).pad_decimals(1) + "x"
	else:
		target_early_text.text = "[right]" + str(target_early_slider.value).pad_decimals(1) + "x"
		
	if target_modi_slider.value >= 0:
			target_modi_current.text = "[right]+" + str(target_modi_slider.value).pad_decimals(1) + "x"
	else:
		target_modi_current.text = "[right]" + str(target_modi_slider.value).pad_decimals(1) + "x"
		


func _on_cus_all_pool_button_pressed():
	if cus_all_pool_button.button_pressed == true:
		SaveNum.cus_all_pool = true
	else:
		SaveNum.cus_all_pool = false


func _on_cus_all_pool_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, CARDS OF ALL TYPES WILL APPEAR IN THE SHOP.\nWHEN DISABLED, STARTING TYPES WILL BE CHOSEN BASED ON THE SELECTED CARDS."), cus_all_pool_button.global_position)


func _on_cus_all_pool_button_mouse_exited():
	tooltip.visible = false


func _on_cus_all_pool_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, CARDS OF ALL TYPES WILL APPEAR IN THE SHOP.\nWHEN DISABLED, STARTING TYPES WILL BE CHOSEN BASED ON THE SELECTED CARDS."), cus_all_pool_button.global_position)


func _on_cus_all_pool_button_focus_exited():
	tooltip.visible = false
	
	
	

@onready var cus_short_button = $CusShortEnabled/CusShortButton


func _on_cus_short_button_pressed():
	if cus_short_button.button_pressed == true:
		SaveNum.cus_short_sell = true
	else:
		SaveNum.cus_short_sell = false


func _on_cus_short_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, OPTION TO SKIP IS REPLACED WITH THE OPTION TO SHORT SELL."), cus_short_button.global_position)


func _on_cus_short_button_focus_exited():
	tooltip.visible = false


func _on_cus_short_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, OPTION TO SKIP IS REPLACED WITH THE OPTION TO SHORT SELL."), cus_short_button.global_position)


func _on_cus_short_button_mouse_exited():
	tooltip.visible = false





func _on_cus_can_skip_button_button_pressed():
	
	
	if cus_can_skip_button_button.button_pressed == true:
		SaveNum.cus_can_skip_card_sel = true
	else:
		SaveNum.cus_can_skip_card_sel = false


func _on_cus_can_skip_button_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, CARD SELECTION CAN BE SKIPPED WITHOUT CHOOSING ANY CARDS."), cus_can_skip_button_button.global_position)


func _on_cus_can_skip_button_button_focus_exited():
	tooltip.visible = false


func _on_cus_can_skip_button_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, CARD SELECTION CAN BE SKIPPED WITHOUT CHOOSING ANY CARDS."), cus_can_skip_button_button.global_position)


func _on_cus_can_skip_button_button_mouse_exited():
	tooltip.visible = false




@onready var cus_fluid_target = $CusFluidTarget
@onready var cus_deduct_balance = $CusDeductBalance

func _on_cus_stacking_balance_button_pressed():
	if cus_stacking_balance_button.button_pressed == true:
		SaveNum.cus_stacking_balance = true
		cus_fluid_target_button.disabled = false
		cus_deduct_balance_button.disabled = false
		
		cus_fluid_target.modulate = Color(1,1,1,1)
		cus_deduct_balance.modulate = Color(1,1,1,1)
		
	else:
		SaveNum.cus_stacking_balance = false
		
		SaveNum.cus_fluid_target_based_on_balance = false
		SaveNum.cus_deduct_balance = false
		
		cus_fluid_target_button.button_pressed = false
		cus_deduct_balance_button.button_pressed = false
		
		cus_fluid_target_button.disabled = true
		cus_deduct_balance_button.disabled = true
		
		cus_fluid_target.modulate = Color(0.5,0.5,0.5,1)
		cus_deduct_balance.modulate = Color(0.5,0.5,0.5,1)

func _on_cus_stacking_balance_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, BALANCE WILL NOT RESET AT THE END OF EACH WEEK.\nIT'S RECOMMENDED TO ENABLE AT LEAST ONE OF TWO OPTIONS BELOW WHEN SELECTING THIS OPTION."), cus_stacking_balance_button.global_position)
	

func _on_cus_stacking_balance_button_focus_exited():
	tooltip.visible = false


func _on_cus_stacking_balance_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, BALANCE WILL NOT RESET AT THE END OF EACH WEEK.\nIT'S RECOMMENDED TO ENABLE AT LEAST ONE OF TWO OPTIONS BELOW WHEN SELECTING THIS OPTION."), cus_stacking_balance_button.global_position)


func _on_cus_stacking_balance_button_mouse_exited():
	tooltip.visible = false





func _on_cus_fluid_target_button_pressed():
	if cus_fluid_target_button.button_pressed == true:
		SaveNum.cus_fluid_target_based_on_balance = true
	else:
		SaveNum.cus_fluid_target_based_on_balance = false


func _on_cus_fluid_target_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, TARGET AMOUNT WILL BE ADJUSTED RELATIVE TO BALANCE AT WEEK START.\nHAS NO EFFECT IF ABOVE OPTION IS DISABLED."), cus_fluid_target_button.global_position)


func _on_cus_fluid_target_button_focus_exited():
	tooltip.visible = false


func _on_cus_fluid_target_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, TARGET AMOUNT WILL BE ADJUSTED RELATIVE TO BALANCE AT WEEK START.\nHAS NO EFFECT IF ABOVE OPTION IS DISABLED."), cus_fluid_target_button.global_position)


func _on_cus_fluid_target_button_mouse_exited():
	tooltip.visible = false







func _on_cus_deduct_balance_button_pressed():
	if cus_deduct_balance_button.button_pressed == true:
		SaveNum.cus_deduct_balance = true
	else:
		SaveNum.cus_deduct_balance = false


func _on_cus_deduct_balance_button_focus_entered():
	show_tooltip(tr("WHEN ENABLED, TARGET AMOUNT WILL BE DEDUCTED FROM BALANCE AT THE END OF EACH WEEK.\nIT IS RECOMMENDED TO ADJUST TARGET MULT WHEN ENABLING THIS OPTION."), cus_deduct_balance_button.global_position)


func _on_cus_deduct_balance_button_focus_exited():
	tooltip.visible = false


func _on_cus_deduct_balance_button_mouse_entered():
	show_tooltip(tr("WHEN ENABLED, TARGET AMOUNT WILL BE DEDUCTED FROM BALANCE AT THE END OF EACH WEEK.\nIT IS RECOMMENDED TO ADJUST TARGET MULT WHEN ENABLING THIS OPTION."), cus_deduct_balance_button.global_position)


func _on_cus_deduct_balance_button_mouse_exited():
	tooltip.visible = false




@onready var target_modi_early_button = $TargetModiEarly/TargetModiEarlyButton
@onready var target_modi_button = $TargetModiBase/TargetModiButton

@onready var target_early_text = $TargetModiEarly/TargetEarlyText
@onready var target_modi_current = $TargetModiBase/TargetModiCurrent

func _on_target_early_slider_drag_ended(value_changed):
	if value_changed == true:
		SaveNum.cus_early_week_debt_mult = target_early_slider.value


func _on_target_early_slider_value_changed(value):
	target_early_slider.value = value
	if value >= 0:
		target_early_text.text = "[right]+" + str(value).pad_decimals(1) + "x"
	else:
		target_early_text.text = "[right]" + str(value).pad_decimals(1) + "x"
	
	target_modi_early_button.value = target_early_slider.value
	SaveNum.cus_early_week_debt_mult = target_early_slider.value
	
#	if mainscreen != null:
#		update_settings_save()


func _on_target_early_slider_button_plus_pressed():
	target_early_slider.value += 0.1

@onready var target_early_title = $TargetModiEarly/TargetEarlyTitle
@onready var target_modi_title = $TargetModiBase/TargetModiTitle

func _on_target_early_slider_button_plus_focus_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEKS 1 AND 2.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_early_title.global_position)


func _on_target_early_slider_button_plus_focus_exited():
	tooltip.visible = false


func _on_target_early_slider_button_plus_mouse_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEKS 1 AND 2.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_early_title.global_position)


func _on_target_early_slider_button_plus_mouse_exited():
	tooltip.visible = false


func _on_target_early_slider_button_minus_pressed():
	target_early_slider.value -= 0.1


func _on_target_early_slider_button_minus_focus_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEKS 1 AND 2.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_early_title.global_position)


func _on_target_early_slider_button_minus_focus_exited():
	tooltip.visible = false


func _on_target_early_slider_button_minus_mouse_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEKS 1 AND 2.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_early_title.global_position)


func _on_target_early_slider_button_minus_mouse_exited():
	tooltip.visible = false





func _on_target_modi_slider_drag_ended(value_changed):
	if value_changed == true:
		SaveNum.cus_week_debt_mult = target_modi_slider.value
	
func _on_target_modi_slider_value_changed(value):
	target_modi_slider.value = value
	if value >= 0:
		target_modi_current.text = "[right]+" + str(value).pad_decimals(1) + "x"
	else:
		target_modi_current.text = "[right]" + str(value).pad_decimals(1) + "x"
	
	target_modi_button.value = target_modi_slider.value
	SaveNum.cus_week_debt_mult = target_modi_slider.value
	
func _on_target_modi_button_plus_pressed():
	target_modi_slider.value += 0.1


func _on_target_modi_button_plus_focus_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEK 3 AND ONWARDS.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_modi_title.global_position)


func _on_target_modi_button_plus_mouse_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEK 3 AND ONWARDS.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_modi_title.global_position)


func _on_target_modi_button_plus_mouse_exited():
	tooltip.visible = false
	
func _on_target_modi_button_minus_pressed():
	target_modi_slider.value -= 0.1


func _on_target_modi_button_minus_focus_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEK 3 AND ONWARDS.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_modi_title.global_position)


func _on_target_modi_button_minus_focus_exited():
	tooltip.visible = false


func _on_target_modi_button_minus_mouse_entered():
	show_tooltip(tr("MODIFY WEEKLY TARGET AMOUNT BY A SELECTED RATE FOR WEEK 3 AND ONWARDS.\nTHIS IS APPLIED ADDITIVELY, ON TOP OF DIFFICULTY MODIFIERS AND THE BASE VALUE OF 1.0X"), target_modi_title.global_position)


func _on_target_modi_button_minus_mouse_exited():
	tooltip.visible = false

