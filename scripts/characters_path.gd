extends Area2D

const CHARACTER_SPEED = -50

func _ready() -> void:
	_process(true)

func _process(delta: float) -> void:
	position.x += CHARACTER_SPEED * delta
