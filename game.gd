extends Node2D

const TITLE_SCREEN = preload("res://scenes/title.tscn")
var title

func _ready():
	title = TITLE_SCREEN.instantiate()
	add_child(title)

func _start_game_pressed():
	# do the start game thing, for now only closes the game
	get_tree().change_scene_to_file("res://scenes/play.tscn")
