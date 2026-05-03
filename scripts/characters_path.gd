extends Area2D

var CHARACTER_SPEED = -80

func _ready() -> void:
	_on_animated_sprite_2d_animation_looped()
	if self==get_parent().get_node("Bee"):
		CHARACTER_SPEED=-90
	_process(true)

func _process(delta: float) -> void:
	position.x += CHARACTER_SPEED * delta

func _on_animated_sprite_2d_animation_looped() -> void:
	$AnimatedSprite2D.play("fly")
