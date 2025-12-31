extends Control

class_name pill

@onready var pill_image = $PillImage
@onready var image_clip = $PillImage/ImageClip
@onready var interact_button = $InteractButton

@onready var animation_player = $AnimationPlayer

var mousein = false
var myindex
var mainscreen : main


@onready var pill_tooltip = $PillTooltip
@onready var pill_desc_tooltip_frame = $PillTooltip/TooltipTitleHolder/PillDescTooltipFrame
@onready var pill_tooltip_name = $PillTooltip/PillTooltipName
@onready var pill_tooltip_desc = $PillTooltip/PillTooltipDesc


func _on_pill_image_mouse_entered():
	image_clip.visible = false
	mousein = true
	if self.scale == Vector2(1,1):
		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1.1,1.1), 0.1).from(Vector2(1,1))
		self.z_index = 1
	
	if myindex != null and interact_button.visible == false:
		pill_tooltip.visible = true
		pill_tooltip_name.text = "[b]" + tr(str(PillsDic.norm_items[str(myindex)]["name"]))
		

		
		
		var c = Callable(PillsDic, "setup_desc_" + str(myindex))
		pill_tooltip_desc.text = c.call(mainscreen, self)
		pill_tooltip_desc.text = mainscreen.format_text(pill_tooltip_desc.text)
		pill_tooltip_desc.text = await mainscreen.wrap_text(pill_tooltip_desc)
		
		pill_desc_tooltip_frame.size.y = pill_tooltip_desc.get_content_height() + 18
		pill_tooltip.size.y = pill_desc_tooltip_frame.size.y + 58
		#pill_tooltip.global_position.y = self.global_position.y - (pill_tooltip.size.y + 10)

	
	
func _on_pill_image_mouse_exited():
	if interact_button.visible == false:
		image_clip.visible = true
		

		var tween = self.create_tween()
		tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
		
		self.z_index = 0
	mousein = false
	
	pill_tooltip.visible = false
	
@onready var use_button = $InteractButton/UseButton
@onready var sell_button = $InteractButton/SellButton

var is_disabled = false

func _input(event):
	if myindex != null:	
		
		if event.is_action_released("right_click"):
			if interact_button.visible == true:
				interact_button.visible = false
			
		if event.is_action_released("left_click"):
			
			if mousein == true and is_disabled == false:
				
				if interact_button.visible == false:
					audio_pill_click.play()
					for x in mainscreen.all_pill_buttons:
						x.interact_button.visible = false
					interact_button.visible = true
					
					sell_button.text = tr("SELL (+") + str(mainscreen.pill_sell_price) + ")"
					
					var c = Callable(PillsDic, "can_use_" + str(myindex))
					
					if c.call(mainscreen, self) == true:
						use_button.disabled = false
					else:
						use_button.disabled = true
					
					pill_tooltip.visible = false
					
				else:
					var tween = self.create_tween()
					tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))
					
					self.z_index = 0
					interact_button.visible = false
					image_clip.visible = true
					
			else:
				
				if self.scale > Vector2(1,1):
				
					var tween = self.create_tween()
					tween.tween_property(self, "scale", Vector2(1,1), 0.1).from(Vector2(1.1,1.1))

				self.z_index = 0
				interact_button.visible = false
				image_clip.visible = true
				

@onready var audio_pill_use = $AudioPillUse
@onready var audio_pill_delete = $AudioPillDelete
@onready var audio_pill_click = $AudioPillClick


var last_index

func use_pill():
	
	mainscreen.pill_used.emit()
	
	animation_player.play("Shake")
	
	
	last_index = myindex
	
	
	
	mainscreen.all_pill_indexes.erase(myindex)
	
	myindex = null
	interact_button.visible = false
	setup()
	mainscreen.pill_hbox.move_child(self, 0)
	
	var c = Callable(PillsDic, "active_pill_" + str(last_index))
	c.call(mainscreen, self)
	
	await animation_player.animation_finished
	
	
	
	
	
	
func setup():
	if myindex != null:
		print(str(myindex) + "myindex")	
		pill_image.texture = PillsDic.norm_items[str(myindex)]["thumbnail"]
	else:
		pill_image.texture = load("res://Graphics/UI/consumable/empty1.png")


func _on_sell_button_pressed():
	
	mainscreen.tokens += mainscreen.pill_sell_price#PillsDic.norm_items[str(myindex)]["sellcost"] * mainscreen.sell_price_mult
	
	audio_pill_delete.play()
	
	mainscreen.all_pill_indexes.erase(myindex)
	
	myindex = null
	interact_button.visible = false
	
	setup()
	
	mainscreen.pill_hbox.move_child(self, 0)
	


func _on_use_button_pressed():
	audio_pill_use.play()
	
	use_pill()
