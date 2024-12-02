extends Control

class_name messanger

func _ready():
	
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	
	var index = 1
	
	for x in forum_users.user_info.size():
		if forum_users.user_info[str(index)]["IsFriend"] == true:
			var new = load("res://messanger/friend_0.tscn")
			var new_friend : friend = new.instantiate()
			
			friend_v_box_container.add_child(new_friend)
			
			new_friend.my_messanger = self
			new_friend.my_index = index
			new_friend.friend_name.text = forum_users.user_info[str(index)]["UserName"]
			
			pass
			
		index += 1
		
	ResourceSaver.save(forum_users, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")



@onready var friend_v_box_container = $FriendList/FriendScrollContainer/FriendVBoxContainer



func load_messages():
	pass
