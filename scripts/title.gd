extends Node2D

func _ready():
	$AudioStreamPlayer.play()
	var bus = AudioServer.get_bus_index("Master")
	var db = AudioServer.get_bus_volume_db(bus)
	$Credits.visible = false
	$Controls.visible = false
	$Controls/HSlider.value = db_to_linear(db)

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


func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))
