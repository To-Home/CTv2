extends TextureRect

class_name mail


@onready var profile_mail = $".."
@onready var mail_open = $"../MailOpen"
@onready var mail_anim = $"../MailAnim"


@export var can_open = false

func _input(event):
	if event is InputEventMouseMotion and profile_mail.visible == true:
		var self_shader = self.material
		var mail_open_shader = mail_open.material
		var mouse_pos = get_global_mouse_position()
		var self_pos = self.global_position
		self_pos.x += size.x/2 *0.5
		self_pos.y += size.y/2
		
		
		self_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		self_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
		mail_open_shader.set("shader_parameter/y_rot" , (mouse_pos.x - self_pos.x)/20)
		mail_open_shader.set("shader_parameter/x_rot" , (self_pos.y - mouse_pos.y)/20)
		
		

	if profile_mail.visible == true and event.is_action_released("left_click"):
		mail_anim.play("mail_open")
		new_mail_audio.play()


@onready var new_mail_audio = $"../../../SFX/new_mail"

func new_mail():
	mail_anim.play("RESET")
	await get_tree().create_timer(0.01).timeout
	mail_anim.play("new_mail")


func idle_anim():
	mail_anim.play("idle")
