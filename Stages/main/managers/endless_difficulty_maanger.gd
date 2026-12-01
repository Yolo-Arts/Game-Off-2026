extends DifficultyManager

func on_tier_changed(tier: int) -> void:
	match tier:
		60:
			spawn_portal(StageConfig.Keys.LarryBoss)
			spawn_rate_multiplier = 0
			allowed_enemies = []
		_:
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier *= 1.1
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"projectile_enemy", &"tank", &"asteroid", &"turret", &"segment"]
