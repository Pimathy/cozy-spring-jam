extends ParallaxLayer

const BACKGROUND_SPEED = -80

func _process(delta: float) -> void:
	self.motion_offset.x += BACKGROUND_SPEED * delta
