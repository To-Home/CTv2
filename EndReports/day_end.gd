extends Control

class_name dayend_report0

var mainscreen : main


var end_shop : dayend_shop
func _on_next_button_pressed():
	var new = load("res://EndReports/day_end_shop.tscn")
	end_shop = new.instantiate()
	
	end_shop.mainscreen = self.mainscreen
	
	self.add_sibling(end_shop)
	
	
	
	self.queue_free()





func _ready():
	if mainscreen.today_weekday_numb == 1:
		pay_loan.visible = true
		next_button.visible = false
	else:
		pay_loan.visible = false
		next_button.visible = true
		
		
	current_balance.text = "[right]BALANCE: $" + str(mainscreen.format_number_big(mainscreen.balance))
	due_amount.text = "[right]DUE THIS WEEK: $" + str(mainscreen.format_number_big(mainscreen.week_due_debt))
@onready var current_balance = $RecapMainTexts/CurrentBalance
@onready var due_amount = $RecapMainTexts/DueAmount

		
@onready var pay_loan = $PayLoan
@onready var next_button = $NextButton

func _on_pay_loan_pressed():
	if mainscreen.balance >= mainscreen.week_due_debt:
		
		
		var balance_tween = self.create_tween()
		balance_tween.tween_method(self.set_balance_display, snapped(mainscreen.balance, 0.1), snapped(mainscreen.balance - mainscreen.week_due_debt, 0.01), 0.5)
		
		
		mainscreen.balance -= mainscreen.week_due_debt
		
		next_button.visible = true
	
	else:
		var balance_tween = self.create_tween()
		balance_tween.tween_method(self.set_balance_display, snapped(mainscreen.balance, 0.1), snapped(mainscreen.balance - mainscreen.week_due_debt, 0.01), 0.5)
		
		
		mainscreen.balance -= mainscreen.week_due_debt
		
		await get_tree().create_timer(1).timeout
		
		self.visible = false
		await get_tree().create_timer(0.1).timeout
		mainscreen.game_over("YOUR LOAN HAS SUFFOCATED YOU")	
	
	pay_loan.visible = false
	
	
func set_balance_display(target):
	current_balance.text = "$" + str(mainscreen.format_number_big(target))
	if target <= 0:
		current_balance.text = "[color=firebrick]$" + str(mainscreen.format_number_big(target))
