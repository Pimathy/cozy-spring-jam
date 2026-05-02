extends Area2D

var CHARACTER_SPEED = -50

func _ready() -> void:
	if self==get_parent().get_node("Bear"):
		CHARACTER_SPEED=-40
	_process(true)

func _process(delta: float) -> void:
	position.x += CHARACTER_SPEED * delta
