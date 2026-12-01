extends DifficultyManager

func on_tier_changed(tier: int) -> void:
	#tier = 0 if tier == 0 else 99
	match tier:
		0: # 0:00 - 1:00
			hp_multiplier = 1.0
			damage_multiplier = 1.0
			spawn_rate_multiplier = 1.0
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy"]
		1:
			hp_multiplier = 1.25
			damage_multiplier = 1.0
			spawn_rate_multiplier = 1.0
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy"]
		2: # 1:00 - 1:30
			hp_multiplier = 1.5
			damage_multiplier = 1.25
			spawn_rate_multiplier = 1.2
			unlock_enemy(&"laser_straight")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight"]
		3: # 1:30 - 2:00
			hp_multiplier = 1.5
			damage_multiplier = 1.5
			spawn_rate_multiplier = 1.4
		_:
			spawn_portal(StageConfig.Keys.TestBossFight)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
	
