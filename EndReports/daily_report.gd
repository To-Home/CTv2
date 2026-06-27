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

@onready var overachieve_bonus = $Report/DayProgressUI/OverachieveBonus
@onready var overachieve_bonus_tag = $Report/DayProgressUI/OverachieveBonus/OverachieveBonusTag


@onready var interest_bonus = $Report/DayProgressUI/InterestBonus
@onready var interest_tag = $Report/DayProgressUI/InterestBonus/InterestTag
@onready var day_bonus_tag = $Report/DayProgressUI/DayText/DayBonusTag

@onready var animation_player = $AnimationPlayer

var totalt


var monkey_bonus = 0

var base_daily = 3


var cur_page = 1




func adjust_font_size(target: RichTextLabel, original_size : int = 0, minimum_size : int = 8, y_pos: int = 0):
	if original_size == 0:
		original_size = target.get_theme_font_size("normal_font_size")
		original_size = target.get_theme_font_size("bold_font_size")
	
	else:
		target.add_theme_font_size_override("normal_font_size", original_size)
		target.add_theme_font_size_override("bold_font_size", original_size)
	if y_pos != 0:
		target.position.y = y_pos
		
	var initial_text : String = target.text
	var initial_offset = 0
	
	target.text = "0"
	initial_offset = target.size.y - target.get_content_height()
	
	#print("BBBBBBBB get_content_height, ", target.get_content_height())
	#
	target.text = initial_text
	
	#print("BBBBBBBB linecount, ", target.get_line_count())
	
	
	if target.get_line_count() > 1:
		var x = 0
		#print("BBBBBBBB2")
		while target.get_line_count() > 1 and target.get_theme_font_size("normal_font_size") > minimum_size:
			#print("BBBBBBBB3")
			target.add_theme_font_size_override("normal_font_size", original_size - x)
			target.add_theme_font_size_override("bold_font_size", original_size - x)
			x += 1
			#print("BBBBBBBB font size ", target.get_theme_font_size("normal_font_size"))
			
	var new_offset = target.size.y - target.get_content_height()
	
	
		
	target.position.y += (new_offset - initial_offset) / 2	
	
	
	
@onready var inflation_title = $InflationReport/InflationTitle

func _ready():
	var ttttt = tr("+1 INTEREST PER 5 TOKENS(MAX XXX):")
	if mainscreen.can_earn_interest == true:
		ttttt = ttttt.replace("XXX", str(mainscreen.max_token_interest))
	else:
		ttttt = ttttt.replace("XXX", str(0))

	
	interest_bonus.text = ttttt
	
	interest.text = tr("+1 INTEREST PER 5 TOKENS(MAX ") + str(mainscreen.max_token_interest) + "):"
	if mainscreen.can_earn_interest == false:
		interest.text = tr("+1 INTEREST PER 5 TOKENS(MAX ") + str(0) + "):"
	
	var percent : float = 0 
	
	adjust_font_size(inflation_title, 45, 8, 159)
	adjust_font_size(week_done_message, 32, 8, 250)
	
	if mainscreen.today_rework_day%5 != 0:
		animation_player.play("ready5")
	else:
		animation_player.play("ready5_FRIDAY")
		
		
		
		
		if mainscreen.balance - mainscreen.week_due_debt > 0:
			percent = snappedi(((mainscreen.balance - mainscreen.week_due_debt) / mainscreen.week_due_debt) * 100, 1)
			if percent >= 1000:
				percent = 999
				
			overachieve_bonus.text = tr("OVERACHIEVEMENT BONUS (+") + str(percent) + "%):"
			if snappedi(percent/10,1) < 2:
				overachieve_bonus_tag.text = "[right]+" + str(snappedi(percent/10,1)) + " TOKEN"
			else:
				overachieve_bonus_tag.text = "[right]+" + str(snappedi(percent/10,1)) + " TOKENS"
				
			overachieve_bonus_tag.text = tr("[right]+10 TOKENS")
			
		else:
				overachieve_bonus.text = tr("OVERACHIEVEMENT BONUS(+0%):")
				overachieve_bonus_tag.text = tr("[right]+0 TOKEN")
		
		
		
				
		overachieve_bonus.text = tr("WEEKLY BONUS:")
		
		
		if mainscreen.portrait_id == 2:
			
			percent = snappedf(((mainscreen.balance - mainscreen.week_due_debt) / mainscreen.week_due_debt) * 100, 1)
			if percent >= 1000:
				percent = 999
			elif percent <= 0:
				percent = 0
#			elif percent <= -10000:
#				percent = 999
			
				
			overachieve_bonus.text = tr("OVERACHIEVEMENT BONUS (+") + str(percent) + "%):"
			
			monkey_bonus = snappedi(percent/10,1)
			
			if monkey_bonus < 2:
				overachieve_bonus_tag.text = "[right]+" + str(monkey_bonus) + " TOKEN"
			else:
				overachieve_bonus_tag.text = "[right]+" + str(monkey_bonus) + " TOKENS"
			
			

			
			
#		if mainscreen.portrait_id == 3:
#			overachieve_bonus.text = tr("APE BONUS: ")
#
#
#			for x in mainscreen.full_deck:
#				var index = mainscreen.full_deck[x]["index"]
#				var fullsize : float = mainscreen.full_deck.size()
#				monkey_bonus = fullsize / 2
##				if ItemDic.norm_items[str(index)]["id"].has(8):
##					monkey_bonus += 1
#
#			overachieve_bonus_tag.text = tr("[right]+" + str(monkey_bonus)  + "TOKENS")
#
	var week = floori(mainscreen.today_rework_day/5)

	if mainscreen.base_token_reward > 0:
		base_reward_tag.text = "[right]+" + str(mainscreen.base_token_reward) + tr(" GOLD")
		day_bonus_tag.text = "[right]+" + str(mainscreen.base_token_reward) + tr(" TOKENS")
	else:
		base_reward_tag.text = "[right]" + str(mainscreen.base_token_reward) + tr(" GOLD")
		day_bonus_tag.text = "[right]" + str(mainscreen.base_token_reward) + tr(" TOKENS")
		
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
	
	if mainscreen.can_earn_interest == false:
		fin_interest = 0
		
	
	
	remaing_bonus.text = tr("OUTPERFORMED TARGET (+") + str(bonus) + "%)"
	bonus_tag.text = "[right]+" + str(fin_bonus) + tr(" GOLD")
	interest_tag.text =  "[right]+" + str(fin_interest) + tr(" TOKEN(S)")
	
	var tempte = tr("DAY XXX COMPLETE!")
	tempte = tempte.replace("XXX", str(mainscreen.today_rework_day))
	
	day_text.text = tempte
	
	
	
	
	
	#IF OVERACHIEVEMENT BONUS IS KEPT
	totalt = fin_interest + snappedi(percent/10,1)
	#IF FLAT BONUS
	if mainscreen.today_rework_day%5 != 0:
		totalt = fin_interest
#	elif mainscreen.portrait_id == 3:
#		totalt = fin_interest + monkey_bonus
		
	elif mainscreen.portrait_id == 2:
		totalt = fin_interest + monkey_bonus
		
	else:
		totalt = fin_interest + 10
		
	total.text = "[right]+" + str(totalt) + tr(" TOKENS")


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
	
	
	GodotLogger.info("DAILY REPORT LOADED", self)
	
	
@onready var week_done_message = $Report/DayProgressUI/WeekDoneMessage

signal inflation_notice_done


func inflation_display():
	
	animation_player.play("inflation_notice")
	await inflation_notice_done
	
	if mainscreen.today_rework_week < 3:
		mainscreen.perk_buy_cost += 5
		mainscreen.pill_buy_cost += 2
	else:
		mainscreen.perk_buy_cost += 3
		mainscreen.pill_buy_cost += 1
		
	cur_page = 2
		
	mainscreen.next_button.disabled = false
	mainscreen.next_button_shine.visible = true
	
	mainscreen.next_button.grab_focus()
		



func aftermath():
	#mainscreen.shop_loaded = true
	
			
	mainscreen.tokens += totalt + mainscreen.base_token_reward
	if is_nan(mainscreen.balance) == true:
		mainscreen.balance = INF
		
	if mainscreen.today_rework_day%5 != 0 and mainscreen.balance > 0 and mainscreen.balance != INF and mainscreen.balance != NAN:
		mainscreen.today_rework_day += 1
		mainscreen.alt_data += 0.1
		
		mainscreen.next_button_control.visible = true
		
		mainscreen.next_button.grab_focus()
		
		mainscreen.button_controls.visible = false
		
		if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 15:
			mainscreen.next_button.disabled = true
			mainscreen.next_button_shine.visible = false
			await get_tree().create_timer(0.5).timeout
			
			mainscreen.tuto_current_step += 1
			mainscreen.tutorial.visible = true
		
		
		
		if mainscreen.tutorial_enabled == true and mainscreen.tuto_current_step == 29:
			mainscreen.next_button.disabled = true
			mainscreen.next_button_shine.visible = false
			await get_tree().create_timer(0.5).timeout
			
			mainscreen.tuto_current_step += 1
			mainscreen.tutorial.visible = true
	
	elif mainscreen.balance < 0 and mainscreen.total_assets < 0:
		await get_tree().create_timer(0.1).timeout
		week_done_message.text = tr("INSUFFICIENT BALANCE. LIQUIDATED.")
		adjust_font_size(week_done_message, 32, 8, 250)
		mainscreen.fin_score = mainscreen.balance
		week_done_message.visible = true
		audio.play()
		await get_tree().create_timer(0.3).timeout
		mainscreen.game_over(tr("LIQUIDATED ON DAY: ") + str(mainscreen.today_rework_day))
		
	else:
		mainscreen.week_finished.emit()
		
		#GAME OVER
		if mainscreen.week_due_debt > roundf(mainscreen.balance) and mainscreen.balance != INF:
			if mainscreen.has_won == false:
				await get_tree().create_timer(0.1).timeout
				week_done_message.text = tr("FAILURE. TARGET UNMET.")
				adjust_font_size(week_done_message, 32, 8, 250)
				mainscreen.fin_score = mainscreen.balance
				week_done_message.visible = true
				audio.play()
				await get_tree().create_timer(0.3).timeout
				mainscreen.game_over(tr("FIRED ON DAY: ") + str(mainscreen.today_rework_day))
		
			else:
				await get_tree().create_timer(0.1).timeout
				week_done_message.text = tr("RETIRING... TARGET UNMET.")
				adjust_font_size(week_done_message, 32, 8, 250)
				mainscreen.fin_score = mainscreen.balance
				week_done_message.visible = true
				audio.play()
				await get_tree().create_timer(0.3).timeout
				mainscreen.game_over(tr("RETIRED ON DAY: ") + str(mainscreen.today_rework_day))
				
		#PASS
		elif mainscreen.today_rework_day != mainscreen.victory_day and mainscreen.balance != INF and mainscreen.balance != NAN: 
			
			await get_tree().create_timer(0.1).timeout
			
			week_done_message.visible = true
			audio.play()
			await get_tree().create_timer(0.3).timeout
			
			pass_sfx.play()
			
			#mainscreen.newday_animation.play("ScreenShake_Green")
			
			if mainscreen.enable_flash == true:
				mainscreen.newday_animation.play("ScreenShake_Green")
			else:
				mainscreen.newday_animation.play("ScreenShake_Green_lessflash")
				
				
			if mainscreen.cus_stacking_balance == false:
				mainscreen.balance = 1000
			elif mainscreen.cus_deduct_balance == true:
				mainscreen.balance -= mainscreen.week_due_debt
				
			mainscreen.today_rework_day += 1
			mainscreen.alt_data += 0.1
			mainscreen.next_button_control.visible = true
			mainscreen.button_controls.visible = false
			
			mainscreen.next_button.grab_focus()
			
			if mainscreen.today_rework_day == 16:
				mainscreen.ach_unlocked(4)
				mainscreen.set_achievement("ACH_ULC_SWAN")
			
			#REMOVE PASSIVE
			for x in mainscreen.all_passive_buttons:
				if x.myindex >= 10000 and x.myindex <= 19999:
					mainscreen.remove_passive(x)
					x.visible = true
			
			
		#VICTORY
		elif mainscreen.today_rework_day == mainscreen.victory_day and mainscreen.balance != INF and mainscreen.balance != NAN:
			await get_tree().create_timer(0.1).timeout
			week_done_message.text = tr("PROMOTION APPROVED.")
			adjust_font_size(week_done_message, 32, 8, 250)
			week_done_message.visible = true
			audio.play()
			await get_tree().create_timer(0.3).timeout
			mainscreen.fin_score = mainscreen.balance
			
			if mainscreen.cus_stacking_balance == false:
				mainscreen.balance = 1000
			elif mainscreen.cus_deduct_balance == true:
				mainscreen.balance -= mainscreen.week_due_debt
				
				
			mainscreen.victory(tr("PROMOTED"))
			
			#REMOVE PASSIVE
			for x in mainscreen.all_passive_buttons:
				if x.myindex >= 10000 and x.myindex <= 19999:
					mainscreen.remove_passive(x)
					x.visible = true
					
			
		elif mainscreen.balance == INF or mainscreen.balance == NAN:
			if mainscreen.balance == NAN:
				mainscreen.balance = INF
			mainscreen.can_save = false
			await get_tree().create_timer(0.1).timeout
			week_done_message.text = tr("PROCESSING...")
			week_done_message.visible = true
			audio.play()
			mainscreen.continue_button.disabled = true
			await get_tree().create_timer(0.3).timeout
			mainscreen.fin_score = mainscreen.balance
			#mainscreen.balance = 1000
			mainscreen.victory(tr("ASCENDED"))
		
			
	
	
	await get_tree().create_timer(0.1).timeout
	
	
	
	
	if (mainscreen.today_rework_day - 1)%5 == 0:
		if mainscreen.difficulty != -1:
			if debt_days.has(str(mainscreen.today_rework_day-1)) == true :
				if mainscreen.today_rework_week <= 2:
					if mainscreen.cus_fluid_target_based_on_balance == false and mainscreen.portrait_id != 9:
						mainscreen.week_due_debt = debt_days[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
					elif mainscreen.portrait_id == 9:
						mainscreen.week_due_debt = pluto_debt_days[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
					else:
						mainscreen.week_due_debt = mainscreen.balance * debt_days_multbased[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
				else:
					if mainscreen.cus_fluid_target_based_on_balance == false and mainscreen.portrait_id != 9:
						print("base target is ", debt_days[str(mainscreen.today_rework_day-1)])
						mainscreen.week_due_debt = debt_days[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
					elif mainscreen.portrait_id == 9:
						mainscreen.week_due_debt = pluto_debt_days[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
					else:
						mainscreen.week_due_debt = mainscreen.balance * debt_days_multbased[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
						
			else:
				mainscreen.week_due_debt *= (mainscreen.today_rework_day/2)
				
		else:
			if debt_days_easy.has(str(mainscreen.today_rework_day-1)) == true :
				if mainscreen.today_rework_week <= 2:
					if mainscreen.cus_fluid_target_based_on_balance == false and mainscreen.portrait_id != 9:
						mainscreen.week_due_debt = debt_days_easy[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
					elif mainscreen.portrait_id == 9:
						mainscreen.week_due_debt = pluto_debt_days_easy[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
					else:
						mainscreen.week_due_debt = mainscreen.balance * debt_days_multbased_easy[str(mainscreen.today_rework_day-1)] * mainscreen.early_week_debt_mult
				else:
					if mainscreen.cus_fluid_target_based_on_balance == false and mainscreen.portrait_id != 9:
						print("base target is ", debt_days[str(mainscreen.today_rework_day-1)])
						mainscreen.week_due_debt = debt_days_easy[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
					elif mainscreen.portrait_id == 9:
						mainscreen.week_due_debt = pluto_debt_days_easy[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
						
					else:
						mainscreen.week_due_debt = mainscreen.balance * debt_days_multbased_easy[str(mainscreen.today_rework_day-1)] * mainscreen.week_debt_mult
			else:
				mainscreen.week_due_debt *= (mainscreen.today_rework_day/2)
		
	

	
@onready var progress_bar = $Report/DayProgressUI/Control/TextureProgressBar


@onready var audio = $Audio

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
#var debt_days : Dictionary = {
#	"0" : 1600,
#	"5" : 2600,
#	"10" : 4000,
#	"15" : 8000,
#	"20" : 20000,
#	"25" : 60000,
#	"30" : 200000,
#	"36" : 800000,
#	"41" : 5000000,
#	"46" : 50000000,
#	"51" : 100000000,
#	"56" : 8000,
#	"61" : 8000,
#	"66" : 8000,
#	"71" : 8000,
#	"76" : 8000,
#	"81" : 8000,
#	"86" : 8000,
#	"91" : 8000,
#	"96" : 8000,
#	"101" : 999999999,
#	"106" : 9999999999,
#}

var debt_days_easy : Dictionary = {
	"0" : 1300,
	"5" : 1900,
	"10" : 2800,
	"15" : 4300,
	"20" : 8500,
	"25" : 20000,
	"30" : 100_000,
	"35" : 500_000,
	"40" : 5_000_000,
	"46" : float(100_000_000),
	"50" : float(100_000_000_000.00),
	"55" : float(1_000_000_000_000_000_000.00),
	"60" : float(1_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"65" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"70" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"75" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"80" : INF,
}



var pluto_debt_days_easy : Dictionary = {
	"0" : 1300,#1.3 - 900; 1000
	"5" : 4500,#1.9 - 900; 1300
	"10" : 50000,#2.8 - 1000; 1900
	"15" : 1_000_000,#4.3 - 1000; 4000
	"20" : 50_000_000,#8.5; 15000
	"25" : 300_000_000_000,#20; 100000
	"30" : 1_000_000_000_000_000,#1_000_000
	"35" : 1_000_000_000_000_000_000_000_000,#500; 100 000 000
	"40" : float(100_000_000_000_000_000_000_000_000_000_000),#5000
	"46" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000),
	"50" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"55" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"60" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"65" : INF,
	"70" : INF,
	"75" : INF,
	"80" : INF,
}

var pluto_debt_days : Dictionary = {
	"0" : 1400,#1.3 - 900; 1000
	"5" : 7000,#1.9 - 900; 1300
	"10" : 400_000,#2.8 - 1000; 1900
	"15" : 80_000_000,#4.3 - 1000; 4000
	"20" : 50_000_000_000,#8.5; 15000
	"25" : 300_000_000_000_000,#20; 100000
	"30" : 1_000_000_000_000_000_000,#1_000_000
	"35" : 1_000_000_000_000_000_000_000_000_000_000,#500; 100 000 000
	"40" : float(100_000_000_000_000_000_000_000_000_000_000_000_000_000),#5000
	"46" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000),
	"50" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"55" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"60" : INF,
	"65" : INF,
	"70" : INF,
	"75" : INF,
	"80" : INF,
}


var debt_days : Dictionary = {
	"0" : 1400,
	"5" : 2100,
	"10" : 3200,
	"15" : 6000,
	"20" : 20000,
	"25" : 80000,
	"30" : 250_000,
	"35" : 1_000_000,
	"40" : 10_000_000,
	"46" : float(1_000_000_000),
	"50" : float(1_000_000_000_000.00),
	"55" : float(1_000_000_000_000_000_000.00),
	"60" : float(1_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"65" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"70" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"75" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"80" : INF,
}


var debt_days_multbased_easy : Dictionary = {
	"0" : 1.3,
	"5" : 1.9,
	"10" : 2.8,
	"15" : 4.3,
	"20" : 8.5,
	"25" : 20,
	"30" : 100,
	"35" : 500,
	"40" : 5_000,
	"46" : float(100_000),
	"50" : float(100_000_000.00),
	"55" : float(1_000_000_000_000_000.00),
	"60" : float(1_000_000_000_000_000_000_000_000_000_000_000.00),
	"65" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"70" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"75" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"80" : INF,
}



var debt_days_multbased : Dictionary = {
	"0" : 1.4,
	"5" : 2.1,
	"10" : 3.2,
	"15" : 6,
	"20" : 20,
	"25" : 80,
	"30" : 250,
	"35" : 1000,
	"40" : 10000,
	"46" : float(1_000_000),
	"50" : float(1_000_000_000.00),
	"55" : float(1_000_000_000_000_000.00),
	"60" : float(1_000_000_000_000_000_000_000_000_000_000_000.00),
	"65" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"70" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"75" : float(1_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000_000.00),
	"80" : INF,
}



func _on_tree_exiting():
	GodotLogger.info("DAILY REPORT EXITED ", self)
