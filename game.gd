extends Node2D

const TITLE_SCREEN = preload("res://scenes/title.tscn")
const PLAY_SCREEN = preload("res://scenes/play.tscn")
var title
var play

func _ready():
	$AudioStreamPlayer.play()
	title = TITLE_SCREEN.instantiate()
	add_child(title)

func _start_game_pressed():
	# do the start game thing, for now only closes the game
	play = PLAY_SCREEN.instantiate()
	add_child(play)
	remove_child(title)

func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()

func _show_menu():
	remove_child(play)
	title = TITLE_SCREEN.instantiate()
	add_child(title)
