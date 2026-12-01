extends EnemyMovementComponent


func setup(_enemy: Enemy, rotates: bool = true) -> void: 
	enemy = _enemy
	rotates_visual = rotates
	var random_dir: Vector2 = Vector2.RIGHT.rotated(randf_range(0, TAU))
	enemy.rotation = randf_range(0, TAU)
	enemy.velocity = random_dir 

func _physics_process(delta: float) -> void:
	var collision: KinematicCollision2D = enemy.move_and_collide(current_speed * enemy.velocity.normalized() * delta)
	if collision:
		enemy.velocity = enemy.velocity.bounce(collision.get_normal())
