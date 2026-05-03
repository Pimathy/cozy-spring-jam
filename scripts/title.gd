extends Node2D

func _ready():
	var bus = AudioServer.get_bus_index("Master")
	var db = AudioServer.get_bus_volume_db(bus)
	$Credits.visible = false
	$Controls.visible = false
	$Controls/HSlider.value = db_to_linear(db)

func _on_start_pressed() -> void:
	# calls function in game.gd script to start the game
	$ClickButton.play()
	get_parent()._start_game_pressed()

func _on_credits_pressed() -> void:
	# shows the "Credit" rectangle
	$ClickButton.play()
	$Credits.visible = true

func _on_controls_pressed() -> void:
	# shows the "Controls" rectangle
	$ClickButton.play()
	$Controls.visible = true
	$Credits_button.visible = false
	$Start_button.visible = false
	$Controls_button.visible = false

func _on_back_pressed() -> void:
	$Credits.visible = false
	$Controls.visible = false
	$Credits_button.visible = true
	$Start_button.visible = true
	$Controls_button.visible = true

func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))

func _on_start_button_mouse_entered() -> void:
	$MouseButton.play()

func _on_credits_button_mouse_entered() -> void:
	$MouseButton.play()

func _on_controls_button_mouse_entered() -> void:
	$MouseButton.play()
