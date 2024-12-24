extends Control

class_name dayend_report


var mainscreen : main

@onready var fail_audio = $FailAudio
@onready var pass_sfx = $PassSFX

@onready var day_tag = $Report/ReportTexts/DayText/DayTag
@onready var today_target = $Report/ReportTexts/TodayTargetText/TodayTarget
@onready var total_value = $Report/ReportTexts/TotalValueText/TotalValue
@onready var bonus_tag = $Report/ReportTexts/BonusText/BonusTag

func _ready():
	day_tag.text = "[right]" + str(mainscreen.today_rework_day) + "/" + str(mainscreen.victory_day)
	today_target.text = "[right]$" + str(mainscreen.format_number_big(mainscreen.week_due_debt))
	total_value.text =  "[right]$" + str(mainscreen.format_number_big(mainscreen.total_value))
	bonus_tag.text = "[right][color=green]+$" + str(mainscreen.format_number_big((mainscreen.selected_stock.amount_bought * mainscreen.selected_stock.dividend/100)+mainscreen.bonus))

func add_bonus():
	mainscreen.balance += mainscreen.bonus
	mainscreen.balance += mainscreen.selected_stock.amount_bought * mainscreen.selected_stock.dividend/100
	mainscreen.bonus = 0
	total_value.text =  "[right]$" + str(mainscreen.format_number_big(mainscreen.total_value))


func target_check():
	if mainscreen.total_value >= mainscreen.week_due_debt:
		target_passed()
	else:
		target_failed()


@onready var pass_fail = $Report/ReportTexts/PassFail
@onready var animation_player = $AnimationPlayer

#@onready var today_target = $Report/ReportTexts/TodayTargetText/TodayTarget
@onready var new_due_fee = $Report/ReportTexts/DueFee/NewDueFee
@onready var due_fee = $Report/ReportTexts/DueFee

func target_passed():
	pass_sfx.play()
	mainscreen.newday_animation.play("ScreenShake_Green")
	#pass_audio.play()
	
	
	if mainscreen.today_rework_day != mainscreen.victory_day:
		new_due_fee.text = "[right]$" + mainscreen.format_number_big(mainscreen.week_due_debt * 1.5)
		due_fee.text = "NEW TARGET:"
	elif mainscreen.today_rework_day == mainscreen.victory_day:
		due_fee.text = "[color=green]INVALID NEW TARGET:"
		new_due_fee.text = "[right][color=green]FINAL TARGET COMPLETED"
	await get_tree().create_timer(1.6).timeout
	mainscreen.shop_loaded = true
	mainscreen.week_due_debt *= 1.5
	mainscreen.next_button.visible = true
	if mainscreen.today_rework_day == mainscreen.victory_day:
		mainscreen.victory("FINAL TARGET COMPLETED")
	


func target_failed():
	fail_audio.play()
	mainscreen.newday_animation.play("ScreenShake")
	pass_fail.text = "[right][color=firebrick]TARGET UNMET"
	mainscreen.next_button.disabled = true
	await get_tree().create_timer(0.1).timeout
	animation_player.pause()
	await get_tree().create_timer(0.8).timeout
	mainscreen.game_over("UNMET TARGET")
	
