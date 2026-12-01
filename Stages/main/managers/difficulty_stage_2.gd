extends DifficultyManager

func on_tier_changed(tier: int) -> void:
	match tier:
		0:
			hp_multiplier = 1.5
			damage_multiplier = 1.5
			spawn_rate_multiplier = 1.2
			unlock_enemy(&"laser_straight")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight"]
		1: 
			hp_multiplier = 1.5
			damage_multiplier = 1.75
			spawn_rate_multiplier = 1.3
		2: 
			hp_multiplier = 1.5
			damage_multiplier = 1.75
			spawn_rate_multiplier = 1.5
			unlock_enemy(&"tank")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"tank"]
		3: 
			hp_multiplier = 1.75
			damage_multiplier = 2.0
			spawn_rate_multiplier = 1.7
		4: 
			hp_multiplier = 2.0
			damage_multiplier = 2.0
			spawn_rate_multiplier = 2.0
		5: 
			hp_multiplier = 2.5
			damage_multiplier = 2.0
			spawn_rate_multiplier = 2.0
		#_: # (increase by 10% of everything each 30 seconds :thinking: )
			#hp_multiplier *= 1.1
			#damage_multiplier *= 1.1
			#spawn_rate_multiplier *= 1.1
			## REMEMBER TO ADD EVERY SINGLE EXISTING ENEMY HERE:
			#allowed_enemies = [&"projectile_enemy", &"turret", &"gold_enemy", &"segment"] 
		_: 
			spawn_portal(StageConfig.Keys.HeartBoss)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
			allowed_enemies = [] 
	
