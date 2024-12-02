extends Control

class_name mychannel


var mainscreen : main



@onready var user_prof_pic = $UserProf/UserProfPic


func _ready():

	user_prof_pic.texture = load("res://Graphics/Portraits/TempPort" + str(mainscreen.portrait_id) + ".png")



var makepostnode : post_article
@onready var post_holder = $PostHolder

func _on_new_post_button_pressed():
	if makepostnode == null:
		var new = load("res://channel/post_article.tscn")
		makepostnode = new.instantiate()
		makepostnode.mainscreen = mainscreen
		

		self.add_sibling(makepostnode)
		mainscreen.loaded_channel = makepostnode
		self.queue_free()
		

func _on_my_channel_button_pressed():
	pass # Replace with function body.
