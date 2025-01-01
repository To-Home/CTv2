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

var totalt

func _ready():
	base_reward_tag.text = "[right]+" + str(mainscreen.base_token_reward) + " TOKENS"
	
	var bonus = ((mainscreen.balance - mainscreen.week_due_debt) / mainscreen.week_due_debt) * 100
	bonus = snapped(bonus, 1)
	
	remaing_bonus.text = "OUTPERFORMED TARGET (+" + str(bonus) + "%)"
	bonus_tag.text = "[right]+" + str(floor(bonus/100)) + " TOKENS"
	interest_tag.text =  "[right]+" + str(floor(mainscreen.tokens/5)) + " TOKENS"
	
	totalt = mainscreen.base_token_reward + floor(bonus/100) + floor(mainscreen.tokens/5)
	
	total.text = "[right]+" + str(totalt) + " TOKENS"


func aftermath():
	mainscreen.shop_loaded = true
	mainscreen.week_due_debt *= 1.5
	mainscreen.next_button.visible = true

	mainscreen.tokens += totalt
	mainscreen.balance = 0

