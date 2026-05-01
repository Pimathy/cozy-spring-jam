extends Node2D

func _ready():
	$Credits.visible = false
	$Controls.visible = false

func _on_start_pressed() -> void:
	# calls function in game.gd script to start the game
	get_parent()._start_game_pressed()

func _on_credits_pressed() -> void:
	# shows the "Credit" rectangle
	$Credits.visible = true

func _on_controls_pressed() -> void:
	# shows the "Controls" rectangle
	$Controls.visible = true

func _on_back_pressed() -> void:
	$Credits.visible = false
	$Controls.visible = false
