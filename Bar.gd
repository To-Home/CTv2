extends Node2D

class_name Bar

@export var day : int

@onready var main_bar : Line2D = $MainBar

@onready var tail_bar : Line2D = $MainBar/TailBar

@onready var volume_bar : Line2D = $MainBar/VolumeBar


@onready var indicator_line : Line2D = $MainBar/TailBar/IndicatorLine
@onready var indicator_marker = $MainBar/TailBar/IndicatorMarker
@onready var indicator_texture = $MainBar/TailBar/IndicatorMarker/IndicatorTexture



@onready var buy_sell = $MainBar/TailBar/IndicatorLine/buy_sell


@onready var bar_label = $RichTextLabel


@export var positive : bool = true



var high
var low
var open
var close
var volume


var relative_open_y
var relative_close_y
var relative_high_y
var relative_low_y

var relative_volume_y
