extends CharacterBody2D

func _ready() -> void:
	_on_animated_sprite_2d_animation_looped()

func _on_animated_sprite_2d_animation_looped() -> void:
	$AnimatedSprite2D.play("move")
