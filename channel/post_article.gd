extends Control

class_name post_article


var mainscreen : main



@onready var select_stock_vbox_container = $CustomizeArticle/SelectStock/SelectStockVboxContainer


func _ready():
	if mainscreen.all_stocks[0] != null:
		chosen_stock = mainscreen.all_stocks[0]
		select_stock_button.text = mainscreen.all_stocks[0].full_name
		select_stock_button.add_theme_color_override("font_color", Color(mainscreen.all_stocks[0].my_color))
	
	setup_choices()

func setup_choices():
	
	var index = 0
	var current_button : select_stock_button_choice
	var current_stock : stock
	
	for x in mainscreen.all_stocks.size():
		current_stock = mainscreen.all_stocks[index]
		current_button = select_stock_vbox_container.get_child(index)
		
		current_button.text = current_stock.full_name
		current_button.add_theme_color_override("font_color", Color(current_stock.my_color))
		current_button.my_color = Color(current_stock.my_color)

		index += 1
		
	while index <= 4:
		current_button = select_stock_vbox_container.get_child(index)
		current_button.visible = false
		
		index += 1




func _on_select_stock_button_pressed():
	setup_choices()
	select_stock_vbox_container.visible = true
	select_stock_button.visible = false
	



@onready var select_stock_button = $CustomizeArticle/SelectStock/SelectStockButton
@onready var select_stock_button_choice_1 = $CustomizeArticle/SelectStock/SelectStockVboxContainer/select_stock_button_choice1
@onready var select_stock_button_choice_2 = $CustomizeArticle/SelectStock/SelectStockVboxContainer/select_stock_button_choice2
@onready var select_stock_button_choice_3 = $CustomizeArticle/SelectStock/SelectStockVboxContainer/select_stock_button_choice3
@onready var select_stock_button_choice_4 = $CustomizeArticle/SelectStock/SelectStockVboxContainer/select_stock_button_choice4
@onready var select_stock_button_choice_5 = $CustomizeArticle/SelectStock/SelectStockVboxContainer/select_stock_button_choice5

func _on_selected_stock_button_changed():
	select_stock_button.text = select_stock_button_choice_1.text
	#select_stock_button.font_color = select_stock_button_choice_1.font_color
	select_stock_button.add_theme_color_override("font_color", select_stock_button_choice_1.my_color)
	chosen_stock = mainscreen.all_stocks[0]
	
	
	select_stock_vbox_container.visible = false
	select_stock_button.visible = true
	
func _on_selected_stock_button_changed2():
	select_stock_button.text = select_stock_button_choice_2.text
	select_stock_button.add_theme_color_override("font_color", select_stock_button_choice_2.my_color)
	chosen_stock = mainscreen.all_stocks[1]
	
	select_stock_vbox_container.visible = false
	select_stock_button.visible = true
	
	
func _on_selected_stock_button_changed3():
	select_stock_button.text = select_stock_button_choice_3.text
	select_stock_button.add_theme_color_override("font_color", select_stock_button_choice_3.my_color)
	chosen_stock = mainscreen.all_stocks[2]
	
	select_stock_vbox_container.visible = false
	select_stock_button.visible = true

func _on_selected_stock_button_changed4():
	select_stock_button.text = select_stock_button_choice_4.text
	select_stock_button.add_theme_color_override("font_color", select_stock_button_choice_4.my_color)
	chosen_stock = mainscreen.all_stocks[3]
	
	select_stock_vbox_container.visible = false
	select_stock_button.visible = true

func _on_selected_stock_button_changed5():
	select_stock_button.text = select_stock_button_choice_5.text
	select_stock_button.add_theme_color_override("font_color", select_stock_button_choice_5.my_color)
	chosen_stock = mainscreen.all_stocks[4]
	
	select_stock_vbox_container.visible = false
	select_stock_button.visible = true





var chosen_stock : stock
var modify_amount : float = 0.1
var modify_positive : bool = true
var modify_date : int = 20


var post_type : String = "FAKE NEWS"
#"FAKE NEWS" / "REGULAR NEWS" / "MARKET PREDICTION"











func post_article_confirm():
	if post_type == "FAKE NEWS":
		if modify_positive == true:
			mainscreen.modify_stock_price(chosen_stock, 1 + modify_amount, randi_range(modify_date, modify_date * 2))
		else:
			mainscreen.modify_stock_price(chosen_stock, 1 - modify_amount, randi_range(modify_date, modify_date * 2))
	
	elif post_type == "REGULAR NEWS":
		pass
		
	elif post_type == "MARKET PREDICTION":
		var on_prediction = false
		var prediction_stock : stock
		var prediction_price : float
		
		mainscreen.on_prediction = true
		mainscreen.prediction_stock = chosen_stock
		mainscreen.prediction_price = select_prediction_spinbox.value

	
	
	mainscreen._on_news_coverer_pressed()
	self.queue_free()
	#pass


func _on_decide_post_y_button_pressed():
	post_article_confirm()
	


func _on_decide_post_n_button_pressed():
	mainscreen._on_news_coverer_pressed()
	mainscreen.loaded_channel = null
	mainscreen._on_news_button_pressed()
	self.queue_free()
	

@onready var change_post_type_v_box = $CustomizeArticle/ChangePostType/ChangePostTypeVBox
@onready var change_post_type = $CustomizeArticle/ChangePostType
@onready var dropbox_coverer = $CustomizeArticle/DropboxCoverer
@onready var change_post_type_button = $CustomizeArticle/ChangePostType/ChangePostTypeButton

@onready var select_stock = $CustomizeArticle/SelectStock
@onready var select_bias = $CustomizeArticle/SelectBias
@onready var select_prediction = $CustomizeArticle/SelectPrediction

func _on_change_post_type_button_pressed():
	change_post_type_v_box.visible = true
	change_post_type.z_index = 1
	dropbox_coverer.visible = true

func _on_change_post_type_fake_news_pressed():
	dropbox_coverer.visible = false
	change_post_type.z_index = 0
	change_post_type_v_box.visible = false
	change_post_type_button.text = "FAKE NEWS"
	post_type = "FAKE NEWS"
	
	select_bias.visible = true
	select_prediction.visible = false


func _on_change_post_type_regular_news_pressed():
	dropbox_coverer.visible = false
	change_post_type.z_index = 0
	change_post_type_v_box.visible = false
	change_post_type_button.text = "REGULAR NEWS"
	post_type = "REGULAR NEWS"
	
	select_bias.visible = false
	select_prediction.visible = false


func _on_change_post_type_prediction_pressed():
	dropbox_coverer.visible = false
	change_post_type.z_index = 0
	change_post_type_v_box.visible = false
	change_post_type_button.text = "MARKET PREDICTION"
	post_type = "MARKET PREDICTION"
	
	select_bias.visible = false
	select_prediction.visible = true
	
@onready var select_prediction_title = $CustomizeArticle/SelectPrediction/SelectPredictionTitle
@onready var select_prediction_spinbox = $CustomizeArticle/SelectPrediction/SelectPredictionSpinbox
@onready var select_prediction_percent_text = $CustomizeArticle/SelectPrediction/SelectPredictionPercentText

func setup_prediction():
	select_prediction_spinbox.value = chosen_stock.my_data[str(chosen_stock.day)]["Close"]* chosen_stock.price_multiplier
	
	if select_prediction_spinbox.value < 10:
		select_prediction_spinbox.step = 0.01
	elif select_prediction_spinbox.value < 100:
		select_prediction_spinbox.step = 0.1
	else:
		select_prediction_spinbox.step = 1
		
	select_prediction_spinbox.max_value = select_prediction_spinbox.value * 10
	

func _on_select_prediction_spinbox_value_changed(value):
	var diff = ((select_prediction_spinbox.value - chosen_stock.my_data[str(chosen_stock.day)]["Close"]* chosen_stock.price_multiplier)/chosen_stock.my_data[str(chosen_stock.day)]["Close"]* chosen_stock.price_multiplier)*100
	if diff > 0:
		select_prediction_percent_text.text = "[color=green](+" + str(diff) + ")%"
	else:
		select_prediction_percent_text.text = "[color=firebrick](" + str(diff) + ")%"
	
