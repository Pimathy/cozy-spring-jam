extends Area2D

var CHARACTER_SPEED = -50

func _ready() -> void:
	_on_animated_sprite_2d_animation_looped()
	if self==get_parent().get_node("Bear") or self==get_parent().get_node("Festival_goers"):
		CHARACTER_SPEED=-40
	_process(true)

func _process(delta: float) -> void:
	position.x += CHARACTER_SPEED * delta

func _on_animated_sprite_2d_animation_looped() -> void:
	if self == get_parent().get_node("Bee"):
		$AnimatedSprite2D.play("fly")
