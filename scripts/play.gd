extends Node2D

@onready var player = $MainCharacter
@onready var bee = $Bee
@onready var bear = $Bear
@onready var festival_goers = $Festival_goers
@onready var third = null

@onready 
var no_text_size =  $First_question/No/Label.get_theme_font_size("font_size")

@onready
var yes_text_size =  $First_question/Yes/Label.get_theme_font_size("font_size")

@onready
var retry_text_size =  $Endings/Retry/Label.get_theme_font_size("font_size")

var choices = {'first':false, 'second':false, 'third':false}
var show_ending = false

func _ready():
	$First_question/Yes.pressed.connect(_on_yes_pressed.bind($First_question/Yes))
	$First_question/No.pressed.connect(_on_no_pressed.bind($First_question/No))
	$Second_question/Yes.pressed.connect(_on_yes_pressed.bind($Second_question/Yes))
	$Second_question/No.pressed.connect(_on_no_pressed.bind($Second_question/No))
	$Third_question/Yes.pressed.connect(_on_yes_pressed.bind($Third_question/Yes))
	$Third_question/No.pressed.connect(_on_no_pressed.bind($Third_question/No))
	
	$Bee.body_entered.connect(_on_body_entered.bind(bee))
	$Bear.body_entered.connect(_on_body_entered.bind(bear))
	$Festival_goers.body_entered.connect(_on_body_entered.bind(festival_goers))
	
	$First_question.visible=false
	$Second_question.visible=false
	$Third_question.visible=false
	$Endings.visible=false
	
	for ending in $Endings.get_children():
		ending.visible = false
	
	_process(true)
	
func _on_body_entered(sender, body: Node2D) -> void:
	if body == bee and sender == player:
		bee.get_node("AnimatedSprite2D").play("idle")
		player.get_node("AnimatedSprite2D").play("idle")
		get_tree().paused = true
		$First_question.visible = true
		
	if body == bear and sender == player:
		bear.get_node("AnimatedSprite2D").play("idle")
		player.get_node("AnimatedSprite2D").play("idle")
		get_tree().paused = true
		$Second_question.visible = true
	
	if body == festival_goers and sender == player:
		player.get_node("AnimatedSprite2D").play("idle")
		get_tree().paused = true
		$Third_question.visible = true

func _on_yes_pressed(button) -> void:
	$ClickButton.play()
	if button.get_parent() == $First_question:
		choices.first = true
		$First_question.visible = false
		
	if button.get_parent() == $Second_question:
		choices.second = true
		$Second_question.visible = false
		
	if button.get_parent() == $Third_question:
		choices.third = true
		$Third_question.visible = false
		show_ending = true
		
	bee.get_node("AnimatedSprite2D").play("fly")
	bear.get_node("AnimatedSprite2D").play("walk")
	player.get_node("AnimatedSprite2D").play("move")
	get_tree().paused = false

func _on_no_pressed(button) -> void:
	$ClickButton.play()
	if button.get_parent() == $First_question:
		choices.first = false
		$First_question.visible = false
		
	if button.get_parent() == $Second_question:
		choices.second = false
		$Second_question.visible = false
		
	if button.get_parent() == $Third_question:
		choices.third = false
		$Third_question.visible = false
		show_ending = true
		
	bee.get_node("AnimatedSprite2D").play("fly")	
	bear.get_node("AnimatedSprite2D").play("walk")
	player.get_node("AnimatedSprite2D").play("move")
	get_tree().paused = false

func _process(delta: float) -> void:
	if show_ending:
		$Endings/Retry.visible = true
		get_tree().paused = true
		$Endings.visible=true
		
		if choices.first == true :
			if choices.second == true :
				if choices.third == true :
					# YES / YES / YES
					$Endings/End1.visible = true
				elif choices.third == false :
					# YES / YES / NO
					$Endings/End2.visible = true
					
			if choices.second == false :
				if choices.third == true :
					# YES / NO / YES
					$Endings/End3.visible = true
				elif choices.third == false :
					# YES / NO / NO
					$Endings/End4.visible = true
					
		elif choices.first == false :
			if choices.second == true :
				if choices.third == true :
					# NO / YES / YES
					$Endings/End8.visible = true
				elif choices.third == false :
					# NO / YES / NO
					$Endings/End7.visible = true
					
			if choices.second == false :
				if choices.third == true :
					# NO / NO / YES
					$Endings/End6.visible = true
				elif choices.third == false :
					# NO / NO / NO
					$Endings/End5.visible = true

func _on_yes_mouse_entered() -> void:
	$First_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size+1)
	$Second_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size+1)
	$Third_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size+1)
	$MouseButton.play()

func _on_no_mouse_entered() -> void:
	$First_question/No/Label.add_theme_font_size_override("font_size", no_text_size+1)
	$Second_question/No/Label.add_theme_font_size_override("font_size", no_text_size+1)
	$Third_question/No/Label.add_theme_font_size_override("font_size", no_text_size+1)
	$MouseButton.play()

func _on_yes_mouse_exited() -> void:
	$First_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size)
	$Second_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size)
	$Third_question/Yes/Label.add_theme_font_size_override("font_size", yes_text_size)

func _on_no_mouse_exited() -> void:
	$First_question/No/Label.add_theme_font_size_override("font_size", no_text_size)
	$Second_question/No/Label.add_theme_font_size_override("font_size", no_text_size)
	$Third_question/No/Label.add_theme_font_size_override("font_size", no_text_size)


func _on_retry_pressed() -> void:
	$ClickButton.play()
	get_tree().paused = false
	get_parent()._show_menu()

func _on_retry_mouse_entered() -> void:
	$Endings/Retry/Label.add_theme_font_size_override("font_size", retry_text_size+1)
	$MouseButton.play()

func _on_retry_mouse_exited() -> void:
	$Endings/Retry/Label.add_theme_font_size_override("font_size", retry_text_size)
