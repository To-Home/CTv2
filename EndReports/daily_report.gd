extends Control

class_name dayend_report



var mainscreen : main

@onready var fail_audio = $FailAudio
@onready var pass_sfx = $PassSFX


@onready var base_reward_tag = $Report/ReportTexts/BaseReward/BaseRewardTag
@onready var bonus_tag = $Report/ReportTexts/RemaingBonus/BonusTag
@onready var total = $Report/ReportTexts/Total
@onready var remaing_bonus = $Report/ReportTexts/RemaingBonus
@onready var interest = $Report/ReportTexts/Interest


@onready var day_text = $Report/DayProgressUI/DayText
@onready var sell_bonus = $Report/DayProgressUI/SellBonus
@onready var sell_bonus_tag = $Report/DayProgressUI/SellBonus/SellBonusTag
@onready var interest_bonus = $Report/DayProgressUI/InterestBonus
@onready var interest_tag = $Report/DayProgressUI/InterestBonus/InterestTag


var totalt

func _ready():

	var week = floori(mainscreen.today_rework_day/5)
	day_1_target.text = "[center]" + str(mainscreen.format_number_big_with_k(debt_days[str((week*5) + 0)]))
	day_2_target.text = "[center]" + str(mainscreen.format_number_big_with_k(debt_days[str((week*5) + 1)]))
	day_3_target.text = "[center]" + str(mainscreen.format_number_big_with_k(debt_days[str((week*5) + 2)]))
	day_4_target.text = "[center]" + str(mainscreen.format_number_big_with_k(debt_days[str((week*5) + 3)]))
	day_5_target.text = "[center]" +  str(mainscreen.format_number_big_with_k(debt_days[str((week*5) + 4)]))
	
	base_reward_tag.text = "[right]+" + str(mainscreen.base_token_reward) + " GOLD"
	
	var bonus = ((mainscreen.balance - mainscreen.week_due_debt) / mainscreen.week_due_debt) * 100
	bonus = snapped(bonus, 1)
	
	var fin_bonus = floor(bonus/100)
	var fin_interest = floor(mainscreen.tokens/5)
	
	if fin_bonus > 5:
		fin_bonus = 5
	if fin_interest > mainscreen.max_token_interest:
		fin_interest = mainscreen.max_token_interest
	
	if fin_bonus > 0:
		mainscreen.target_beaten_100.emit()
	
	interest.text = "INTEREST (MAX " + str(mainscreen.max_token_interest) + "):"
	
	remaing_bonus.text = "OUTPERFORMED TARGET (+" + str(bonus) + "%)"
	bonus_tag.text = "[right]+" + str(fin_bonus) + " GOLD"
	interest_tag.text =  "[right]+" + str(fin_interest) + " TOKEN(S)"
	
	day_text.text = "DAY " + str(mainscreen.today_rework_day) + " COMPLETE!"
	sell_bonus_tag.text = "[right]+" + str(mainscreen.remaining_sells) + " TOKEN(S)"
	
	totalt = mainscreen.remaining_sells + fin_interest
	
	total.text = "[right]+" + str(totalt) + " TOKENS"


#	if mainscreen.today_rework_day == 1:
#		progress_bar.value = 0
#	elif mainscreen.today_rework_day == 2:
#		progress_bar.value = 1
#	elif mainscreen.today_rework_day == 3:
#		progress_bar.value = 2
#	elif mainscreen.today_rework_day == 4:
#		progress_bar.value = 3
#	elif mainscreen.today_rework_day == 5:
#		progress_bar.value = 0
#	elif (mainscreen.today_rework_day-2)%4 == 0:
#		progress_bar.value = 1
#
	if mainscreen.today_rework_day%5 == 0:
		progress_bar.value = 4
	elif (mainscreen.today_rework_day+1)%5 == 0:
		progress_bar.value = 3
	elif (mainscreen.today_rework_day+2)%5 == 0:
		progress_bar.value = 2
	elif (mainscreen.today_rework_day+3)%5 == 0:
		progress_bar.value = 1
	elif (mainscreen.today_rework_day+4)%5 == 0:
		progress_bar.value = 0
		
func aftermath():
	mainscreen.shop_loaded = true
	if debt_days.has(str(mainscreen.today_rework_day)) == true :
		mainscreen.week_due_debt = debt_days[str(mainscreen.today_rework_day)]
	else:
		mainscreen.week_due_debt *= (mainscreen.today_rework_day/2)
		
	mainscreen.next_button.visible = true
	
	var base_daily = 1
	
	mainscreen.tokens += totalt + base_daily
	mainscreen.balance = 0
	mainscreen.today_rework_day += 1

@onready var progress_bar = $Report/DayProgressUI/Control/ProgressBar

func progressbar_tween():
	var tween = self.create_tween()
	var value = progress_bar.value
	if progress_bar.value != 4:
		tween.tween_property(progress_bar, "value", value+1, 0.25).from(value)
	else:
		tween.tween_property(progress_bar, "value", 0, 0.25).from(value)



@onready var day_1_target = $Report/DayProgressUI/Control/Control2/day1target
@onready var day_2_target = $Report/DayProgressUI/Control/Control2/day2target
@onready var day_3_target = $Report/DayProgressUI/Control/Control2/day3target
@onready var day_4_target = $Report/DayProgressUI/Control/Control2/day4target
@onready var day_5_target = $Report/DayProgressUI/Control/Control2/day5target

#FRIDAY ON 4, 9, 14
var debt_days : Dictionary = {
	"0" : 1000,
	"1" : 2000,
	"2" : 3000,
	"3" : 4000,
	"4" : 5000,
	"5" : 6000,
	"6" : 7000,
	"7" : 8000,
	"8" : 9000,
	"9" : 10000,
	"10" : 11000,
	"11" : 12000,
	"12" : 13000,
	"13" : 14000,
	"14" : 99999,
	"15" : 99999,
	"16" : 99999,
	
}
