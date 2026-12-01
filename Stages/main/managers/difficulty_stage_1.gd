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
			hp_multiplier = 1.25
			damage_multiplier = 1.25
			spawn_rate_multiplier = 1.2
			unlock_enemy(&"laser_straight")
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight"]
		3: # 1:30 - 2:00
			hp_multiplier = 1.5
			damage_multiplier = 1.5
			spawn_rate_multiplier = 1.4
		4: # 2:00 - 2:30
			hp_multiplier = 2.0
			damage_multiplier = 1.75
			spawn_rate_multiplier = 2.0
		#5: # 2:30 - 3:00
			#hp_multiplier = 2.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#6: # 3:00 - 3:30
			#hp_multiplier = 2.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#7: # 3:30 - 4:00 
			#hp_multiplier = 3.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
			#unlock_enemy(&"tank")
			#allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy", &"laser_straight", &"tank"]
		#8: # 4:00 - 4:30
			#hp_multiplier = 3.5
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#8: # 4:30 - 5:00
			#hp_multiplier = 4.0
			#damage_multiplier = 2.0
			#spawn_rate_multiplier = 2.5
		_:
			spawn_portal(StageConfig.Keys.TestBossFight)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
	
