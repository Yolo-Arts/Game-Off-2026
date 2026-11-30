class_name EnemyBullet extends BulletProjectile

signal done

func break_projectile(same_color: bool = true) -> void:
	if same_color:
		var stats = player.get_current_stats()
		player.energy_component.increase_energy(stats.ram_bullet_energy_increase)
		player.health_component.heal(stats.ram_bullet_fuel_increase)
	
	# TODO make better projectile particles.
	ObjectPool.spawn(ObjectPool.bullet_impact_scene, global_position)
	done.emit()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	await get_tree().create_timer(5.0).timeout
	if not is_charging:
		done.emit()

func _start_lifetime_timer() -> void:
	if _timer_started or projectile_stats == null:
		return
	_timer_started = true
	var wait: float = projectile_stats.life_time_seconds if not projectile_stats.use_range else projectile_stats.convert_range_to_life_time()
	get_tree().create_timer(wait).timeout.connect(done.emit)
