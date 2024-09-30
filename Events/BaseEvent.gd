extends Node2D


class_name Event

var main_screen : main


#COPY 3 FUNCTIONS WHEN MAKING INDIVIDUAL EVENTS

#1. CHECK
#THIS IS TO CHECK IF EVENT CAN TRIGGER

#2. EVENT BASIC FUNCTION
#FUNCTIONS OF WHAT EACH CHOICES DO

#3. UNIQUE FUNCTION
#IF THERE ARE ANYTHING UNIQUE NEEDED

#4. DEATH
#REMOVING WHATEVER WAS ADDED IN UNIQUE


@export var event_id = 1

@export var event_title : String
@export var event_desc : String

@export var title1 : String
@export var title2 : String
@export var title3 : String


@export var thumbnail : Texture2D
var description1 : String = "SAMPLE DESC 1"
var description2 : String = "SAMPLE DESC 2"
var description3 : String = "SAMPLE DESC 3"

@export var personal_var : float = 0

@export var show_duration_1 = true
@export var show_duration_2 = true
@export var show_duration_3 = true

#MINUS 1 TO DURATION TURNS = ACTUAL DURATION TURNS
#2 IS MINIMUM
@export var duration_turns = 100:
	set(value):
		duration_turns = value
		
		if finished_load == true:
			print("is finished_load")
			if choice_numb == 1:
				if show_duration_1 == true:
					connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns) + " TURN(S) REMAINING)\n\n" + str(description1)
				else:
					connected_thumbnail.tooltip_label.text = str(title1) + "[color=gray][font_size=20]" + "\n\n" + str(description1)
			if choice_numb == 2:
				if show_duration_2 == true:
					connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns) + " TURN(S) REMAINING)\n\n" + str(description2)
				else:
					connected_thumbnail.tooltip_label.text = str(title2) + "[color=gray][font_size=20]" + "\n\n" + str(description2)
			if choice_numb == 3:
				if show_duration_3 == true:
					connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns) + " TURN(S) REMAINING)\n\n" + str(description3)
				else:
					connected_thumbnail.tooltip_label.text = str(title3) + "[color=gray][font_size=20]" + "\n\n" + str(description3)

	
@export var duration_turns1 = 2
@export var duration_turns2 = 2
@export var duration_turns3 = 2


var finished_load = false

var connected_thumbnail :
	set(value):
		connected_thumbnail = value
		finished_load = true	
		print(finished_load)



#CHECK IF EVENT CAN BE SPAWNED
#RETURN TRUE IF POSSIBLE, FALSE IF NOT
func check() -> bool:
	if main_screen.health > -1:
		return true
	else:
		return false

#POPS UP CHOICE PANEL AT SPAWN


#THIS FUCTION GETS TRIGGERED WHEN SPAWNED, AND AT START OF EVERY TURN
#FIRST, CHECK DURATION, AND IF IT IS VALID, TRIGGER FUNCTION.

#2, MIDDLE IS DEFAULT FOR CHOICE NUMBER
var choice_numb = 2

#var choice_panel = null
@onready var choice_panel = $ChoicePanel
@onready var choice_title = $ChoicePanel/TextureRect/ChoiceTitle
@onready var choice_desc = $ChoicePanel/TextureRect/ChoiceDesc


@onready var text_1 = $ChoicePanel/TextureRect/ChoiceLeft/text1
@onready var text_2 = $ChoicePanel/TextureRect/ChoiceMiddle/text2
@onready var text_3 = $ChoicePanel/TextureRect/ChoiceRight/text3



func event_setup():
	#choice_panel = self.get_child(0)
	choice_panel.visible = true
	
	
	choice_title.text = "[right]" + event_title
	choice_desc.text = "[right]" + event_desc
	
	text_1.text = "[center]"+ title1
	text_2.text = "[center]"+ title2
	text_3.text = "[center]"+ title3
	
	
	self.global_position = main_screen.simple_pop_up_box.global_position
	

func event_basic_function():
	#CHECK AND DECREASE DURATION.
	print("event basic func triggered for " + str(self))
	duration_turns -= 1
		
	#AND THEN, TRIGGER DEPENDING ON MADE CHOICE
	
	if choice_numb == 1:
		main_screen.health_modifier -= 10
		
		
		#duration_turns = duration_turns1
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	
	if choice_numb == 2:
		#duration_turns = duration_turns2
		event_unique_function()
		
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
		
	if choice_numb == 3:
		main_screen.reputation_modifier -= 10	
		#duration_turns = duration_turns3
		
		if finished_load == false:
			connected_thumbnail.tooltip_label.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) +" TURN(S) REMAINING)\n\n" + str(description3)
		
	
#THIS FUNCTION GETS TRIGGERED WHEN SPAWNED.
#NEEDS A 'DE-TRIGGER' FUCTION TO BE TRIGGERED ON DEATH.

var already_triggered = false
func event_unique_function():
	if choice_numb == 2 and already_triggered == false:
		main_screen.today_age += 100
		connected_thumbnail.tooltip_label.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	
	already_triggered = true
	
#END EVENT FUNCTION.
#FIRST, DETRIGGER UNIQUE EVENT, IF HAVE ANY.
#ONLY THEN, QUEUE FREE CONNECTED THUMBNAIL AND SELF.

func death():
	
	if choice_numb == 2:
		main_screen.today_age -= 100
	
	
	connected_thumbnail.queue_free()
	self.queue_free()



@onready var choice_left = $ChoicePanel/TextureRect/ChoiceLeft
@onready var choice_middle = $ChoicePanel/TextureRect/ChoiceMiddle
@onready var choice_right = $ChoicePanel/TextureRect/ChoiceRight

@onready var select_event_audio = $SelectEventAudio

func _on_choice_left_pressed():
	select_event_audio.play()
	choice_numb = 1
	duration_turns = duration_turns1 +1
	choice_panel.queue_free()
	event_basic_function()

func _on_choice_middle_pressed():
	select_event_audio.play()
	choice_numb = 2
	duration_turns = duration_turns2 +1
	choice_panel.queue_free()
	event_basic_function()

func _on_choice_right_pressed():
	select_event_audio.play()
	choice_numb = 3
	duration_turns = duration_turns3 +1
	choice_panel.queue_free()
	event_basic_function()


@onready var skill_tooltip_1 = $ChoicePanel/TextureRect/ChoiceLeft/SkillTooltip1
@onready var skill_tooltip_2 = $ChoicePanel/TextureRect/ChoiceMiddle/SkillTooltip2
@onready var skill_tooltip_3 = $ChoicePanel/TextureRect/ChoiceRight/SkillTooltip3

@onready var skill_tooltip_label_1 = $ChoicePanel/TextureRect/ChoiceLeft/SkillTooltip1/Skill_tooltip_label1
@onready var skill_tooltip_label_2 = $ChoicePanel/TextureRect/ChoiceMiddle/SkillTooltip2/Skill_tooltip_label2
@onready var skill_tooltip_label_3 = $ChoicePanel/TextureRect/ChoiceRight/SkillTooltip3/Skill_tooltip_label3


func _on_choice_left_mouse_entered():
	if show_duration_1 == true:
		skill_tooltip_label_1.text = str(title1) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns1) + " TURN(S) REMAINING)\n\n" + str(description1)
	else:
		skill_tooltip_label_1.text = str(title1) + "[color=gray][font_size=20]" + "\n\n" + str(description1)
	skill_tooltip_1.visible = true

func _on_choice_middle_mouse_entered():
	if show_duration_2 == true:
		skill_tooltip_label_2.text = str(title2) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns2) + " TURN(S) REMAINING)\n\n" + str(description2)
	else:
		skill_tooltip_label_2.text = str(title2) + "[color=gray][font_size=20]" + "\n\n" + str(description2)
		
	skill_tooltip_2.visible = true

func _on_choice_right_mouse_entered():
	if show_duration_3 == true:
		skill_tooltip_label_3.text = str(title3) + "\n[color=gray][font_size=20]" + "(" + str(duration_turns3) + " TURN(S) REMAINING)\n\n" + str(description3)
	else:
		skill_tooltip_label_3.text = str(title3) + "[color=gray][font_size=20]" + "\n\n" + str(description3)
	skill_tooltip_3.visible = true


func _on_choice_left_mouse_exited():
	skill_tooltip_1.visible = false

func _on_choice_middle_mouse_exited():
	skill_tooltip_2.visible = false


func _on_choice_right_mouse_exited():
	skill_tooltip_3.visible = false
