extends Control

class_name dayend_report


var mainscreen : main

@onready var fail_audio = $FailAudio
@onready var pass_sfx = $PassSFX


@onready var base_reward_tag = $Report/ReportTexts/BaseReward/BaseRewardTag
@onready var bonus_tag = $Report/ReportTexts/RemaingBonus/BonusTag
@onready var interest_tag = $Report/ReportTexts/Interest/InterestTag
@onready var total = $Report/ReportTexts/Total
@onready var remaing_bonus = $Report/ReportTexts/RemaingBonus
@onready var interest = $Report/ReportTexts/Interest

var totalt

func _ready():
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
	interest_tag.text =  "[right]+" + str(fin_interest) + " GOLD"
	
	totalt = mainscreen.base_token_reward + fin_bonus + fin_interest
	
	total.text = "[right]+" + str(totalt) + " GOLD"


func aftermath():
	mainscreen.shop_loaded = true
	if debt_days.has(str(mainscreen.today_rework_day)) == true :
		mainscreen.week_due_debt = debt_days[str(mainscreen.today_rework_day)]
	else:
		mainscreen.week_due_debt *= (mainscreen.today_rework_day/2)
		
	mainscreen.next_button.visible = true

	mainscreen.tokens += totalt
	mainscreen.balance = 0


var debt_days : Dictionary = {
	"1" : 300,
	"2" : 800,
	"3" : 1200,
	"4" : 2100,
	"5" : 3500
}
