extends Enemy

func _process(delta: float) -> void:
	super(delta)
	shooter = max(shooter - delta, 0.0)
	if shooter == 0.0:
		shooter = shoot_time
		shoot()
