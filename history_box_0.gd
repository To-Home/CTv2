extends Button

class_name history_box





var mainscreen:
	set(value):
		mainscreen = value
		
		if mainscreen.is_controller == true:
			self.focus_mode = 2

@onready var cover_box = $CoverBox
@onready var cover_box_click = $CoverBoxClick

var cover_tween
@onready var play_stop_audio = $playStopAudio
@onready var portrait = $Portrait


#func _ready():
#	if mainscreen.is_controller == false:
#		self.focus_mode = 2
	

func _input(event):
	if event.is_action_pressed("scroll_up") or event.is_action_pressed("scroll_down"):
		#cover_box_click.visible = false

		mainscreen.save_preview.visible = false
		
var mouse_in = false:
	set(value):
		mouse_in = value
		
		if mouse_in == true:
			if cover_tween == null:
				cover_tween = self.create_tween()
			else:
				cover_tween.stop()
			
			cover_tween = self.create_tween()
			
			
			cover_tween.set_trans(Tween.TRANS_EXPO)
			cover_tween.tween_property(cover_box, "size:y", 0, 0.55*Engine.time_scale)
			cover_tween.play()
			
			await cover_tween.finished
			cover_box_click.visible = false
			
			mainscreen.hover_audio.play()
#			var get: StyleBoxTexture = cover_box.get_theme_stylebox("Panel")
#			get.modulate_color = Color.html("ffffff")
#
			
		else:
			cover_box_click.visible = true
			
			if cover_tween == null:
				cover_tween = self.create_tween()
			else:
				cover_tween.stop()
			
			cover_tween = self.create_tween()
			
			
			cover_tween.set_trans(Tween.TRANS_EXPO)
			cover_tween.tween_property(cover_box, "size:y", 154, 0.3*Engine.time_scale)
			cover_tween.play()


func _on_mouse_entered():
	if self.focus_mode != 2:
		mouse_in = true
		
		#self.modulate = Color.html("ffffff")
		setup_preview(parsed_save)
		
		
		if self.global_position.x > 650:
			mainscreen.save_preview.global_position.x = self.global_position.x - (mainscreen.save_preview.size.x + 4)
		else:
			mainscreen.save_preview.global_position.x = self.global_position.x + 284
			
		mainscreen.save_preview.global_position.y = self.global_position.y# + 165
		
func _on_mouse_exited():
	if self.focus_mode != 2:
		mouse_in = false
		cover_box_click.visible = true
		#self.modulate = Color.html("ffffff99")
		mainscreen.save_preview.visible = false
		reset_preview()

@onready var log_text_1 = $LogBox1/LogText1
@onready var log_text_2 = $LogBox2/LogText2
@onready var log_text_3 = $LogBox3/LogText3

@onready var win_status_text = $WinStatusText
@onready var history_date_text = $HistoryDatePanel/HistoryDateText

var id : String


#@onready var cards_preview_whole = $SavePreview/CardsPreviewWhole
#@onready var cards_preview = $SavePreview/CardsPreviewWhole/CardsPreview
#@onready var card_display_0 = $SavePreview/CardsPreviewWhole/CardsPreview/CardsContainer/CardDisplay0
#@onready var perks_preview_whole = $SavePreview/PerksPreviewWhole
#@onready var perks_preview = $SavePreview/PerksPreviewWhole/PerksPreview
#@onready var perk_display_0 = $SavePreview/PerksPreviewWhole/PerksPreview/PerksContainer/PerkDisplay0
#
#@onready var cards_container = $SavePreview/CardsPreviewWhole/CardsPreview/CardsContainer
#@onready var perks_container = $SavePreview/PerksPreviewWhole/PerksPreview/PerksContainer


func reset_preview():
	for x in mainscreen.perks_container.get_child_count() - 1:
		mainscreen.perks_container.get_child(x+1).queue_free()
	
	for x in mainscreen.cards_container.get_child_count() - 1:
		mainscreen.cards_container.get_child(x+1).queue_free()
	
	#mainscreen.cards_container.size.x = 0
	mainscreen.cards_container.size.y = 0
	
	#mainscreen.cards_preview.size.x = 0
	mainscreen.cards_preview.size.y = 0
	#mainscreen.cards_preview.custom_minimum_size.x = 0
	mainscreen.cards_preview.custom_minimum_size.y = 0
	
	#mainscreen.cards_preview_whole.size.x = 0
	mainscreen.cards_preview_whole.size.y = 0
	#mainscreen.cards_preview_whole.custom_minimum_size.x = 0
	mainscreen.cards_preview_whole.custom_minimum_size.y = 0
		

func sort_type(a, b):
	
	var ind_a = parsed_save["full_deck"][a]["index"]
	var ind_b = parsed_save["full_deck"][b]["index"]
	
	var type_a = ItemDic.norm_items[str(ind_a)]["id"]
	var type_b = ItemDic.norm_items[str(ind_b)]["id"]
	
#	if (ind_a > 2000 and ind_b < 2000) or (ind_a > 200 and ind_a < 300 and ind_b < 200):
#		return true
#
#	else:
#		return false
		
	if type_a > type_b:
		return true
	elif type_a == type_b:
		if ind_a > ind_b:
			return true
		else:
			return false

	return false

func setup_preview(parsed_save):
	var n = 0
	for x in 5:
		await get_tree().create_timer(0.1*Engine.time_scale).timeout
		if mouse_in == true:
			n += 1
	
	if n == 5 and parsed_save != null:
		
		var key = parsed_save["full_deck"].keys()
		
		key.sort_custom(sort_type)
		
		for x in parsed_save["full_deck"].keys().size():
			
			
			var new = mainscreen.card_display_0.duplicate()
			mainscreen.card_display_0.add_sibling(new)
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			print("/////LOADING ARCHIVE KEYS", key)
			var dict_key = key[x]
			var index = parsed_save["full_deck"][dict_key]["index"]
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
		
		#mainscreen.cards_container.size.x = 0
		mainscreen.cards_container.size.y = 0
		
		#mainscreen.cards_preview.size.x = 0
		mainscreen.cards_preview.size.y = 0
		#mainscreen.cards_preview.custom_minimum_size.x = 0
		mainscreen.cards_preview.custom_minimum_size.y = 0
		
		#mainscreen.cards_preview_whole.size.x = 0
		mainscreen.cards_preview_whole.size.y = 0
		#mainscreen.cards_preview_whole.custom_minimum_size.x = 0
		mainscreen.cards_preview_whole.custom_minimum_size.y = 0
		
		
		
		
		#mainscreen.cards_preview.custom_minimum_size.x = (mainscreen.cards_container.size.x *0.75) + 20
		mainscreen.cards_container.size.y = 0
		mainscreen.cards_preview.size.y =  (mainscreen.cards_container.size.y * 0.75) + 40
		
		
		
		
		
		#mainscreen.cards_preview.size.y = mainscreen.cards_preview.custom_minimum_size.y
		
		#mainscreen.cards_preview_whole.custom_minimum_size.x = mainscreen.cards_preview.custom_minimum_size.x
		mainscreen.cards_preview_whole.custom_minimum_size.y = mainscreen.cards_preview.size.y
		#mainscreen.cards_preview_whole.size.y = mainscreen.cards_preview.size.y
#		print("88888 cards_container.size ", mainscreen.cards_container.size.y)
#		print("88888 CARDS PREVIEW SIZE ", mainscreen.cards_preview.size.y)
#		print("88888 cards_preview_whole.custom_minimum_size ", mainscreen.cards_preview_whole.custom_minimum_size.y)
#
	#	mainscreen.cards_container.size.x = 0
	#	mainscreen.cards_container.size.y = 0
	#
	#	mainscreen.cards_preview_whole.size.x = 0
	#	mainscreen.cards_preview_whole.size.y = 0
	#	mainscreen.cards_preview.size.x = 0
	#	mainscreen.cards_preview.size.y = 0
		
		var list : Array = parsed_save["all_passive_indexes"].duplicate()
		list.sort()
			
		for x in list.size():
			
				
			if list[x] < 10000:
				
				
				
				var new = mainscreen.perk_display_0.duplicate()
				mainscreen.perk_display_0.add_sibling(new)
				new.visible = true
				
				var target : TextureRect = new.get_child(0)
				var index = list[x]
				target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
				
				
				
				
		
	#	mainscreen.perks_container.size.x = 0
	#	mainscreen.perks_container.size.y = 0
	#
	#	mainscreen.perks_preview.custom_minimum_size.x == mainscreen.perks_container.size.x + 20
	#	mainscreen.perks_preview.custom_minimum_size.y == mainscreen.perks_container.size.y + 40
	#
		
		
		
		#mainscreen.perks_container.size.x = 0
		mainscreen.perks_container.size.y = 0
		
		#mainscreen.perks_preview_whole.size.x = 0
		mainscreen.perks_preview_whole.size.y = 0
		mainscreen.perks_preview_whole.custom_minimum_size.x = 0
		mainscreen.perks_preview_whole.custom_minimum_size.y = 0
		
		#mainscreen.perks_preview.size.x = 0
		mainscreen.perks_preview.size.y = 0
		#mainscreen.perks_preview.custom_minimum_size.x = 0
		mainscreen.perks_preview.custom_minimum_size.y = 0
		
		
		#mainscreen.perks_preview.custom_minimum_size.x = (mainscreen.perks_container.size.x *0.75) + 20
		mainscreen.perks_container.size.y = 0
		mainscreen.perks_preview.size.y = (mainscreen.perks_container.size.y *0.75) + 40
		
		#mainscreen.perks_preview_whole.custom_minimum_size.x = mainscreen.perks_preview.custom_minimum_size.x
		mainscreen.perks_preview_whole.custom_minimum_size.y = mainscreen.perks_preview.size.y
		
		
		mainscreen.save_preview.visible = true
			
var parsed_save

func setup_save(myid : String):
	id = myid
	var savefile = FileAccess.open("user://archive/" + myid + "/archive.save", FileAccess.READ)
	
	parsed_save = JSON.parse_string(savefile.get_as_text())
	
	savefile.close()
	
	var port_id = parsed_save["portrait_id"]
	if port_id == 0:
		port_id = 1
		
	portrait.texture = load("res://Graphics/Portraits/port" + str(port_id) + ".png")
	
	
	if parsed_save["has_won"] == true:
		
		var new1 : StyleBoxTexture = self.get("theme_override_styles/normal")
		new1.modulate_color = Color.html("5bffa0")
		
		var new2 : StyleBoxTexture = self.get("theme_override_styles/hover")
		new2.modulate_color = Color.html("5bffa0")
		
		var new3 : StyleBoxTexture = self.get("theme_override_styles/pressed")
		new3.modulate_color = Color.html("00a159")
		
		var new4 : StyleBoxTexture = self.get("theme_override_styles/focus")
		new4.modulate_color = Color.html("cdffdc")
		
		log_text_1.text = tr("[right][color=green]DAY ") + str(parsed_save["today_rework_day"])# + "/" + str(parsed_save["victory_day"])
		var difficulty_text : String = ""
		
		if parsed_save["difficulty"] == 0:
			difficulty_text += tr("[right]INTERN")
		elif parsed_save["difficulty"] == 1:
			difficulty_text += tr("[right]JUNIOR")
		elif parsed_save["difficulty"] == 2:
			difficulty_text += tr("[right]SENIOR")
		elif parsed_save["difficulty"] == 3:
			difficulty_text += tr("[right]DIRECTOR")
		elif parsed_save["difficulty"] == 4:
			difficulty_text += tr("[right]CHAIRMAN")
		elif parsed_save["difficulty"] == 5:
			difficulty_text += tr("[right]OLIGARCH")
			
		log_text_2.text = "[right][color=green]" + difficulty_text
		
		
		var year = myid.left(4)
		var month = myid[4] + myid[5]
		var day = myid[6] + myid[7]
		
		var total_date = year + " / " + month + " / " + day
		
		log_text_3.text = "[right][color=green]" + parsed_save["cur_version"]
		
		history_date_text.text = "[center][color=green]" + total_date
		
		win_status_text.text = tr("[right][color=green]PROMOTED")
	
	else:
		
		var today = parsed_save["today_rework_day"]
		
		log_text_1.text = tr("[right][color=red]DAY ") + str(today)# + "/" + str(parsed_save["victory_day"])
		var difficulty_text : String = ""
		
		if parsed_save["difficulty"] == 0:
			difficulty_text = tr("[right]INTERN")
		elif parsed_save["difficulty"] == 1:
			difficulty_text = tr("[right]JUNIOR")
		elif parsed_save["difficulty"] == 2:
			difficulty_text = tr("[right]SENIOR")
		elif parsed_save["difficulty"] == 3:
			difficulty_text = tr("[right]DIRECTOR")
		elif parsed_save["difficulty"] == 4:
			difficulty_text = tr("[right]CHAIRMAN")
		elif parsed_save["difficulty"] == 5:
			difficulty_text = tr("[right]OLIGARCH")
		
		log_text_2.text = "[right][color=red]" + difficulty_text
		
		
		var year = myid.left(4)
		var month = myid[4] + myid[5]
		var day = myid[6] + myid[7]
		
		var total_date = year + " / " + month + " / " + day
		
		if parsed_save.has("cur_version"):
			log_text_3.text = "[right][color=red]" + parsed_save["cur_version"]
		else:
			log_text_3.text = "[right][color=red]OVERFLOW"
			
		history_date_text.text = "[center][color=red]" + total_date
		
		win_status_text.text = tr("[right][color=red]FIRED")

	
	
	#setup_preview(parsed_save)



func _on_pressed():
	#play_stop_audio.play()
	#await play_stop_audio.finished
	
	SaveNum.archive_id = int(id)


	Events.change_scene.emit("res://MainScreen.tscn")


func _on_focus_entered():
	if parsed_save != null:
		
		var key = parsed_save["full_deck"].keys()
		
		key.sort_custom(sort_type)
		
		for x in parsed_save["full_deck"].keys().size():
			
			
			var new = mainscreen.card_display_0.duplicate()
			mainscreen.card_display_0.add_sibling(new)
			new.visible = true
			
			var target : TextureRect = new.get_child(0)
			#var keys : Array = parsed_save["full_deck"].keys()
			print("/////LOADING ARCHIVE KEYS", key)
			var dict_key = key[x]
			var index = parsed_save["full_deck"][dict_key]["index"]
			target.texture = ItemDic.norm_items[str(index)]["thumbnail"]
		
		
		#mainscreen.cards_container.size.x = 0
		mainscreen.cards_container.size.y = 0
		
		#mainscreen.cards_preview.size.x = 0
		mainscreen.cards_preview.size.y = 0
		#mainscreen.cards_preview.custom_minimum_size.x = 0
		mainscreen.cards_preview.custom_minimum_size.y = 0
		
		#mainscreen.cards_preview_whole.size.x = 0
		mainscreen.cards_preview_whole.size.y = 0
		#mainscreen.cards_preview_whole.custom_minimum_size.x = 0
		mainscreen.cards_preview_whole.custom_minimum_size.y = 0
		
		
		
		
		#mainscreen.cards_preview.custom_minimum_size.x = (mainscreen.cards_container.size.x *0.75) + 20
		mainscreen.cards_container.size.y = 0
		mainscreen.cards_preview.size.y =  (mainscreen.cards_container.size.y * 0.75) + 40
		
		
		
		
		
		#mainscreen.cards_preview.size.y = mainscreen.cards_preview.custom_minimum_size.y
		
		#mainscreen.cards_preview_whole.custom_minimum_size.x = mainscreen.cards_preview.custom_minimum_size.x
		mainscreen.cards_preview_whole.custom_minimum_size.y = mainscreen.cards_preview.size.y
		#mainscreen.cards_preview_whole.size.y = mainscreen.cards_preview.size.y
#		print("88888 cards_container.size ", mainscreen.cards_container.size.y)
#		print("88888 CARDS PREVIEW SIZE ", mainscreen.cards_preview.size.y)
#		print("88888 cards_preview_whole.custom_minimum_size ", mainscreen.cards_preview_whole.custom_minimum_size.y)
#
	#	mainscreen.cards_container.size.x = 0
	#	mainscreen.cards_container.size.y = 0
	#
	#	mainscreen.cards_preview_whole.size.x = 0
	#	mainscreen.cards_preview_whole.size.y = 0
	#	mainscreen.cards_preview.size.x = 0
	#	mainscreen.cards_preview.size.y = 0
		
		var list : Array = parsed_save["all_passive_indexes"].duplicate()
		list.sort()
			
		for x in list.size():
			
				
			if list[x] < 10000:
				
				
				
				var new = mainscreen.perk_display_0.duplicate()
				mainscreen.perk_display_0.add_sibling(new)
				new.visible = true
				
				var target : TextureRect = new.get_child(0)
				var index = list[x]
				target.texture = PassiveDic.norm_items[str(index)]["thumbnail"]
				
				
				
				
		
	#	mainscreen.perks_container.size.x = 0
	#	mainscreen.perks_container.size.y = 0
	#
	#	mainscreen.perks_preview.custom_minimum_size.x == mainscreen.perks_container.size.x + 20
	#	mainscreen.perks_preview.custom_minimum_size.y == mainscreen.perks_container.size.y + 40
	#
		
		
		
		#mainscreen.perks_container.size.x = 0
		mainscreen.perks_container.size.y = 0
		
		#mainscreen.perks_preview_whole.size.x = 0
		mainscreen.perks_preview_whole.size.y = 0
		mainscreen.perks_preview_whole.custom_minimum_size.x = 0
		mainscreen.perks_preview_whole.custom_minimum_size.y = 0
		
		#mainscreen.perks_preview.size.x = 0
		mainscreen.perks_preview.size.y = 0
		#mainscreen.perks_preview.custom_minimum_size.x = 0
		mainscreen.perks_preview.custom_minimum_size.y = 0
		
		
		#mainscreen.perks_preview.custom_minimum_size.x = (mainscreen.perks_container.size.x *0.75) + 20
		mainscreen.perks_container.size.y = 0
		mainscreen.perks_preview.size.y = (mainscreen.perks_container.size.y *0.75) + 40
		
		#mainscreen.perks_preview_whole.custom_minimum_size.x = mainscreen.perks_preview.custom_minimum_size.x
		mainscreen.perks_preview_whole.custom_minimum_size.y = mainscreen.perks_preview.size.y
		
		
		mainscreen.save_preview.visible = true

		mouse_in = true
		if self.global_position.x > 650:
			mainscreen.save_preview.global_position.x = self.global_position.x - (mainscreen.save_preview.size.x + 4)
		else:
			mainscreen.save_preview.global_position.x = self.global_position.x + 284
			
		mainscreen.save_preview.global_position.y = self.global_position.y# + 165
	
	var scroller : ScrollContainer = self.get_parent().get_parent()
	scroller.ensure_control_visible(self)
	
func _on_focus_exited():
	mouse_in = false
	cover_box_click.visible = true
	#self.modulate = Color.html("ffffff99")
	mainscreen.save_preview.visible = false
	reset_preview()
