extends Node

class_name itemdic


var norm_items : Dictionary = {
	"1" : {
		"name" : "ITEM 1",
		"thumbnail" : load("res://Graphics/UI/shop/shop8.png"),
		"desc" : "[color=green]INCREASE[/color] BALANCE\nBALANCE +$9999",
		"price" : 4999
	},
	"2" : {
		"name" : "ITEM 2",
		"thumbnail" : load("res://Graphics/UI/shop/shop9.png"),
		"desc" : "NO EFFECT",
		"price" : 99999
	},
	"3" : {
		"name" : "ITEM 3",
		"thumbnail" : load("res://Graphics/UI/shop/shop12.png"),
		"desc" : "NO EFFECT",
		"price" : 10
	},
	"4" : {
		"name" : "ITEM 4",
		"thumbnail" : load("res://Graphics/UI/shop/shop11.png"),
		"desc" : "NO EFFECT",
		"price" : 5
	},
}


func add_item_1(mainscreen:main):
	mainscreen.balance += 9999

func add_item_2(mainscreen:main):
	pass

func add_item_3(mainscreen:main):
	pass

func add_item_4(mainscreen:main):
	pass
