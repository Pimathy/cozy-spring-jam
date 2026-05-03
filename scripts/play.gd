extends Node2D

@onready var player = $MainCharacter
@onready var bee = $Bee
@onready var bear = $Bear
@onready var third = null

var choices = {'first':false, 'second':false, 'third':false}

func _ready():
	$First_question/Yes.pressed.connect(_on_yes_pressed.bind($First_question/Yes))
	$First_question/No.pressed.connect(_on_no_pressed.bind($First_question/No))
	$Second_question/Yes.pressed.connect(_on_yes_pressed.bind($Second_question/Yes))
	$Second_question/No.pressed.connect(_on_no_pressed.bind($Second_question/No))
	$Third_question/Yes.pressed.connect(_on_yes_pressed.bind($Third_question/Yes))
	$Third_question/No.pressed.connect(_on_no_pressed.bind($Third_question/No))
	
	$Bee.body_entered.connect(_on_body_entered.bind(bee))
	$Bear.body_entered.connect(_on_body_entered.bind(bear))
	
func _on_body_entered(sender, body: Node2D) -> void:
	if body == bee and sender == player:
		bee.get_node("AnimatedSprite2D").play("idle")
		player.get_node("AnimatedSprite2D").play("idle")
		get_tree().paused = true
		$First_question.visible = true
		
	if body == bear and sender == player:
		player.get_node("AnimatedSprite2D").play("idle")
		get_tree().paused = true
		$Second_question.visible = true

func _on_yes_pressed(button) -> void:
	if button.get_parent() == $First_question:
		choices.first = true
		$First_question.visible = false
		
	if button.get_parent() == $Second_question:
		choices.second = true
		$Second_question.visible = false
		
	if button.get_parent() == $Third_question:
		choices.third = true
		$Third_question.visible = false
	bee.get_node("AnimatedSprite2D").play("fly")
	player.get_node("AnimatedSprite2D").play("move")
	get_tree().paused = false

func _on_no_pressed(button) -> void:
	if button.get_parent() == $First_question:
		choices.first = false
		$First_question.visible = false
		
	if button.get_parent() == $Second_question:
		choices.second = false
		$Second_question.visible = false
		
	if button.get_parent() == $Third_question:
		choices.third = false
		$Third_question.visible = false
	bee.get_node("AnimatedSprite2D").play("fly")	
	player.get_node("AnimatedSprite2D").play("move")
	get_tree().paused = false
