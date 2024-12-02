extends TextureRect

class_name message_class

@onready var trade_message = $".."
@onready var main_screen : main = $"../../.."

@onready var new_message = $"../../../SFX/new_message"
@onready var simple_tick = $"../../../SFX/simple_tick"


func _ready():
	var self_shader = self.material
	self_shader.set("shader_parameter/y_rot", 0)
	self_shader.set("shader_parameter/x_rot" , 0)

func _input(event):
	if event is InputEventMouseMotion and trade_message.visible == true:
		var self_shader = self.material
		#var mail_open_shader = mail_open.material
		var mouse_pos = get_global_mouse_position()
		var self_pos = self.global_position
		self_pos.x += size.x/2
		self_pos.y += size.y/2
		
		
		self_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		self_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
		#mail_open_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		#mail_open_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
	if event.is_action_released("left_click"):
		if main_screen.phase == 1:
			if trade_message.visible == true:
				#new_message.play()
				trade_message.visible = false
				show_message()
			
			elif trade_notification.visible == true and message_done == true:
				trade_notification.visible = false
				simple_tick.play()
				if main_screen.queued_messages != 0:
					await get_tree().create_timer(0.2).timeout
					trade_message.visible = true
					#show_message()
				else:
					if main_screen.next_phase_button.visible == false:
						if main_screen.queued_messages == 0:
							main_screen.unplayable = false
					
var recieved_title : String = ""
var recieved_desc : String = ""
var recieved_sender : String = ""


@onready var trade_notification = $"../../TradeNotification"

@onready var noti_title = $"../../TradeNotification/NotificationBox/NotiTitle"
@onready var noti_desc = $"../../TradeNotification/NotificationBox/NotiDesc"
@onready var noti_sender = $"../../TradeNotification/NotificationBox/NotiSender"


var message_done = false

func show_message():
	show_message_to_player(main_screen.queued_message_info[main_screen.queued_messages]["title_text"],main_screen.queued_message_info[main_screen.queued_messages]["desc_text"],main_screen.queued_message_info[main_screen.queued_messages]["sender_text"])
	main_screen.queued_messages -= 1
			
func show_message_to_player(title:String, desc:String, sender:String):
	new_message.play()
	message_done = false
	
	noti_title.text = str(title)
	noti_desc.text = str(desc)
	noti_sender.text = "FROM:" + str(sender)
	
	trade_notification.visible = true
	
	var desc_tween = noti_desc.create_tween()
	desc_tween.tween_property(noti_desc, "visible_ratio", 1.0, 0.5).from(0.0)
	
	await get_tree().create_timer(0.5).timeout
	new_message.stop()
	message_done = true
