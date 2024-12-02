extends Control

class_name forum

func _ready():
	if FileAccess.file_exists("user://save" + str(SaveNum.save_number) + "/forumuser.tres") == false:
		var global_settings_data = SaveForumUser.new()
		ResourceSaver.save(global_settings_data, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")


#func _input(event):
#	if event.is_action_pressed("ui_accept"):
#		gen_new_post(mainscreen.all_stocks.pick_random())
#
		
		
@onready var post_v_box_container = $Posts/PostScrollContainer/PostVBoxContainer



func gen_new_user():
	
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	
	var forum_user_index = forum_users.user_info.size() + 1
	

	
	#ENABLE WHEN MAIN SCREEN IS CONNECTED
	#if mainscreen.fake_user_chance > randi_range(1,100):
	if 50 > randi_range(1,100):
		#IS FAKE USER
		print("fake user generated")
		
		forum_users.user_info[str(forum_user_index)] = {
			 "IsRealUser": false,
			 "IsFriend": false,
			 "Power": randi_range(1,100),
			 "Reliability": randi_range(80,100),
			 "Goodwill": randi_range(0,20),
			 "UserPicIndex": randi_range(1,99),
			 "UserName": forum_users.UsernamePrefixPool.pick_random() + forum_users.UsernameSuffixPool.pick_random(),
			 "UserAge": randi_range(0,100),
			 "UserDesc": randi_range(1,99),
		}
	
	else:
		#IS REAL USER
		forum_users.user_info[str(forum_user_index)] = {
			 "IsRealUser": true,
			 "IsFriend": false,
			 "Power": randi_range(1,100),
			 "Reliability": randi_range(80,100),
			 "Goodwill": randi_range(0,20),
			 "UserPicIndex": randi_range(1,99),
			 "UserName": forum_users.UsernamePrefixPool.pick_random() + forum_users.UsernameSuffixPool.pick_random(),
			 "UserAge": randi_range(100,500),
			 "UserDesc": randi_range(1,99),
		 
		}


	ResourceSaver.save(forum_users, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")	

func gen_new_post(target_stock : stock, shitpost_rate : int, change_percent: int, prediction_time_hr : int):
	print("new post")
	var new = load("res://forum/post_0.tscn")
	var new_post : forum_post = new.instantiate()
	
	
	post_v_box_container.add_child(new_post)
	post_v_box_container.move_child(new_post, 0)
	
	
	
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	var forum_user_index = forum_users.user_info.size()
	
	if forum_user_index < 3:
		gen_new_user()
	
	var picked_user_index = str(randi_range(1, forum_users.user_info.size()))
	
	
	
	var post_username = forum_users.user_info[picked_user_index]["UserName"]
	
	
	
	new_post.forum_node = self
	new_post.poster_index = picked_user_index
	
	#POST INFO
	new_post.post_writer.text = "By " + str(post_username)
	new_post.post_time.text = str(mainscreen.today_hour) + ":" + str(mainscreen.today_minute)
	
	
	
	#POST DESC
	#HOW MUCH IN FUTURE, WE ARE READING. IN 5 MINUTES. 5 = 25 MINUTES. 12 = 1 HOUR.
	var is_real_user = false
	
	if forum_users.user_info[picked_user_index]["IsRealUser"] == true:
		is_real_user = true
	
	var is_shit_post = true
	
	if shitpost_rate < randi_range(1,100):
		is_shit_post = false
	
	new_post.post_desc.text = new_post.gen_post_desc(target_stock, is_real_user, change_percent, is_shit_post, prediction_time_hr)

	
	if forum_users.blocked_index.has(picked_user_index) == true:
		new_post.queue_free()
		if forum_users.blocked_index.size() < forum_users.user_info.size():
			gen_new_post(target_stock, shitpost_rate, change_percent, prediction_time_hr)
		else:
			gen_new_user()
			gen_new_post(target_stock, shitpost_rate, change_percent, prediction_time_hr)






@onready var user_info = $UserInfo
@onready var user_name = $UserInfo/UserInfoPannel/UserName
@onready var user_age = $UserInfo/UserInfoPannel/UserAge


var current_user_index : String

func show_user_info(selected_post : forum_post):
	user_info.visible = true
	
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	
	current_user_index = selected_post.poster_index
	
	user_name.text = forum_users.user_info[selected_post.poster_index]["UserName"]
	user_age.text = "[right]ACCOUNT LIFETIME: " + str(forum_users.user_info[selected_post.poster_index]["UserAge"]) + " DAYS"
	





func _on_user_info_hide_button_pressed():
	user_info.visible = false
	
	
	
func _on_user_block_button_pressed():
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	forum_users.blocked_index.append(current_user_index)
	
	
	
	var child_index = 0
	for x in post_v_box_container.get_child_count():
		var checking_post : forum_post = post_v_box_container.get_child(child_index)
		if checking_post.poster_index == current_user_index:
			checking_post.queue_free()
			
		child_index += 1
		
	ResourceSaver.save(forum_users, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")	

func _on_user_add_friend_button_pressed():
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")	
	
	forum_users.user_info[str(current_user_index)]["IsFriend"] = true
	
	ResourceSaver.save(forum_users, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")


var mainscreen : main





func _on_unblock_all_pressed():
	var forum_users : SaveForumUser = load("user://save" + str(SaveNum.save_number) + "/forumuser.tres")
	forum_users.blocked_index.clear()
	ResourceSaver.save(forum_users, "user://save" + str(SaveNum.save_number) + "/forumuser.tres")	


