extends DifficultyManager

func on_tier_changed(tier: int) -> void:
	print("tier changed")
	print("Stage 3")
	match tier:
		0:
			hp_multiplier = 2.0
			damage_multiplier = 1.5
			spawn_rate_multiplier = 1.3
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"projectile_enemy"]
		1:
			hp_multiplier = 2.0
			damage_multiplier = 1.5
			spawn_rate_multiplier = 1.75
			unlock_enemy(&"tank")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"projectile_enemy", &"tank"]
		2: 
			hp_multiplier = 2.5
			damage_multiplier = 1.75
			unlock_enemy(&"segment")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"projectile_enemy", &"tank", &"segment"]
			spawn_rate_multiplier = 1.5
		3: 
			hp_multiplier = 3.00
			damage_multiplier = 1.75
			spawn_rate_multiplier = 2.0
			unlock_enemy(&"asteroid")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"projectile_enemy", &"tank", &"asteroid", &"segment"]
		4: 
			hp_multiplier = 3.5
			damage_multiplier = 2.0
			spawn_rate_multiplier = 2.25
		_:
			spawn_portal(StageConfig.Keys.LarryBoss)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
			allowed_enemies = [] 
	
