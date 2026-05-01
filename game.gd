extends Node2D

const TITLE_SCREEN = preload("res://title.tscn")
var title

func _ready():
	title = TITLE_SCREEN.instantiate()
	add_child(title)
