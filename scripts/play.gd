extends Node2D

@onready var player = $MainCharacter
var choices = {'first':false, 'second':false, 'third':false}

func _on_bee_body_entered(body: Node2D) -> void:
	if body == player:
		$First_question.visible = true
		get_tree().paused = true
	pass

func _on_yes_pressed() -> void:
	choices.first = true
	$First_question.visible = false
	get_tree().paused = false

func _on_no_pressed() -> void:
	choices.first = false
	$First_question.visible = false
	get_tree().paused = false
