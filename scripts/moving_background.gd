extends ParallaxLayer

const BACKGROUND_SPEED = -30

func _process(delta: float) -> void:
	self.motion_offset.x += BACKGROUND_SPEED * delta
