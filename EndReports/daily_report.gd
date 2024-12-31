extends Control

class_name dayend_report


var mainscreen : main

@onready var fail_audio = $FailAudio
@onready var pass_sfx = $PassSFX


@onready var base_reward_tag = $Report/ReportTexts/BaseReward/BaseRewardTag
@onready var bonus_tag = $Report/ReportTexts/RemaingBonus/BonusTag
@onready var interest_tag = $Report/ReportTexts/Interest/InterestTag
@onready var total = $Report/ReportTexts/Total

var totalt

func _ready():
	base_reward_tag.text = "[right]+" + str(mainscreen.base_token_reward) + " TOKENS"
	bonus_tag.text = "[right]+" + str(mainscreen.remaining_sells) + " TOKENS"
	interest_tag.text =  "[right]+" + str(floor(mainscreen.tokens/5)) + " TOKENS"
	
	totalt = mainscreen.base_token_reward + mainscreen.remaining_sells + floor(mainscreen.tokens/5)
	
	total.text = "[right]+" + str(totalt) + " TOKENS"


func aftermath():
	mainscreen.shop_loaded = true
	mainscreen.week_due_debt *= 1.5
	mainscreen.next_button.visible = true

	mainscreen.tokens += totalt
	mainscreen.balance = 0

