extends Node2D

@onready 
var start_text_size =  $Start_button/Label.get_theme_font_size("font_size")

@onready
var credits_text_size =  $Start_button/Label.get_theme_font_size("font_size")

@onready
var controls_text_size =  $Start_button/Label.get_theme_font_size("font_size")

@onready
var back_text_size =  $Credits/Back/Label.get_theme_font_size("font_size")

func _ready():
	var bus = AudioServer.get_bus_index("Master")
	var db = AudioServer.get_bus_volume_db(bus)
	$Credits.visible = false
	$Controls.visible = false
	$Controls/HSlider.value = db_to_linear(db)

func _on_start_pressed() -> void:
	# calls function in game.gd script to start the game
	$ClickButton.play()
	print(get_parent())
	get_parent()._start_game_pressed()

func _on_credits_pressed() -> void:
	# shows the "Credit" rectangle
	$ClickButton.play()
	$Credits.visible = true
	$Credits_button.visible = false
	$Start_button.visible = false
	$Controls_button.visible = false

func _on_controls_pressed() -> void:
	# shows the "Controls" rectangle
	$ClickButton.play()
	$Controls.visible = true
	$Credits_button.visible = false
	$Start_button.visible = false
	$Controls_button.visible = false
	$Spring_festival.visible = false

func _on_back_pressed() -> void:
	$Credits.visible = false
	$Controls.visible = false
	$Credits_button.visible = true
	$Start_button.visible = true
	$Controls_button.visible = true
	$Spring_festival.visible = true
	$ClickButton.play()

func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))

func _on_start_button_mouse_entered() -> void:
	$Start_button/Label.add_theme_font_size_override("font_size", start_text_size+1)
	$MouseButton.play()

func _on_credits_button_mouse_entered() -> void:
	$Credits_button/Label.add_theme_font_size_override("font_size", credits_text_size+1)
	$MouseButton.play()

func _on_controls_button_mouse_entered() -> void:
	$Controls_button/Label.add_theme_font_size_override("font_size", controls_text_size+1)
	$MouseButton.play()

func _on_start_button_mouse_exited() -> void:
	$Start_button/Label.add_theme_font_size_override("font_size", start_text_size)

func _on_credits_button_mouse_exited() -> void:
	$Credits_button/Label.add_theme_font_size_override("font_size", credits_text_size)

func _on_controls_button_mouse_exited() -> void:
	$Controls_button/Label.add_theme_font_size_override("font_size", controls_text_size)

func _on_back_mouse_entered() -> void:
	$Credits/Back/Label.add_theme_font_size_override("font_size", back_text_size+1)
	$Controls/Back/Label.add_theme_font_size_override("font_size", back_text_size+1)
	$MouseButton.play()

func _on_back_mouse_exited() -> void:
	$Credits/Back/Label.add_theme_font_size_override("font_size", back_text_size)
	$Controls/Back/Label.add_theme_font_size_override("font_size", back_text_size)
