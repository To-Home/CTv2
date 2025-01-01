extends Button


class_name MyPassiveButton

@onready var skill_thumbnail = $SkillThumbnail


var mainscreen : main
var stack = 1
var sellprice

var myindex :
	set(value):
		myindex = value
		
func connect_signal():
	print(str(myindex) + "myindex")
	var c = Callable(PassiveDic, "signal_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

func disconnect_signal():
	print(str(myindex) + "myindex")
	var c = Callable(PassiveDic, "disconnect_passive_" + str(myindex))
	c.call(mainscreen, self)
	
	#mainscreen.connect("loan_repaid" , passive_func)

var queued_trigger = false

func passive_func():
	var c = Callable(PassiveDic, "passive_item_" + str(myindex))
	c.call(mainscreen, self)
	

func passive_queue_sell():
	if mainscreen.current_passive != self:
		mainscreen.trigger_next_passive(self)

@onready var no_skill_sfx = $NoSkillSFX
@onready var skill_shine = $SkillShine
@onready var animation_player = $AnimationPlayer


func setup_button():
	if myindex != null:
		skill_thumbnail.texture = PassiveDic.norm_items[str(myindex)]["thumbnail"]
		#remaining_trigger_time = ItemDic.norm_items[str(myindex)]["trigger_dur"]
		
		if sellprice == null:
			sellprice = PassiveDic.norm_items[str(myindex)]["sellprice"]
		


func _on_mouse_entered():
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		
		self.z_index = 1
		
		grey_block.visible = false
		
		mouse_inside = true

func _on_mouse_exited():
	if interact_button.visible == false:
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
		
		grey_block.visible = true
	
	mouse_inside = false

var mouse_inside = false


@onready var popup = $Popup
@onready var grey_block = $GreyBlock
@onready var interact_button = $InteractButton
@onready var info_button = $InteractButton/InfoButton

func _input(event):
	if myindex != null:
#		if (event.is_action_pressed("right_click") or event.is_action_pressed("left_click")) and mouse_inside == true:
#			var x = load("res://EndReports/passive_info_popup.tscn")
#			var desc = x.instantiate()
#
#			desc.is_shop_popup = false
#
#			mainscreen.inven_info_holder.add_child(desc)
#
#
#			desc.mainscreen = self.mainscreen
#			desc.connected_button = self
#			desc.item_index = myindex

			
		if event.is_action_released("left_click"):
			if mouse_inside == true:
				interact_button.visible = true
				
				
			elif self.scale > Vector2(1,1):
				
				var tween = self.create_tween()
				tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
				
				self.z_index = 0
				
				grey_block.visible = true
				interact_button.visible = false
	



func _on_info_button_pressed():
	var x = load("res://EndReports/passive_info_popup.tscn")
	var desc = x.instantiate()
	
	desc.is_shop_popup = false
	
	if mainscreen.inven_info_holder.get_child_count() > 0:
		mainscreen.inven_info_holder.get_child(0).queue_free()
	
	mainscreen.inven_info_holder.add_child(desc)
	
	mainscreen.inven_info_holder.add_child(desc)
	
	
	desc.mainscreen = self.mainscreen
	desc.connected_button = self
	desc.item_index = myindex
	
	interact_button.visible = false
	var tween = self.create_tween()
	tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
	
	self.z_index = 0
	
	grey_block.visible = true
