extends DifficultyManager

func on_tier_changed(tier: int) -> void:
	match tier:
		0: # 0:00 - 0:30
			hp_multiplier = 1.0
			damage_multiplier = 1.0
			spawn_rate_multiplier = 1.0
			#allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy"]
			allowed_enemies = EnemySources.current_enemy_registry.enemies.keys()

		1: # 0:30 - 1:00
			#hp_multiplier = 1.1
			#damage_multiplier = 1.1
			#spawn_rate_multiplier = 1.2
			pass
		2: # 1:00 - 1:30
			#hp_multiplier = 1.25
			#damage_multiplier = 1.25
			#spawn_rate_multiplier = 1.4
			#unlock_enemy(&"turret")
			#allowed_enemies = [&"turret", &"gold_enemy"]
			pass
		#3: # 1:30 - 2:00
			#hp_multiplier = 1.5
			#damage_multiplier = 1.5
			#spawn_rate_multiplier = 1.65
		#4: # 2:00 - 2:30
			#hp_multiplier = 2.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
			#unlock_enemy(&"projectile_enemy")
			#allowed_enemies = [&"projectile_enemy", &"turret", &"gold_enemy"]
		#5: # 2:30 - 3:00
			#hp_multiplier = 2.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#6: # 3:00 - 3:30
			#hp_multiplier = 2.5
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
			#unlock_enemy(&"segment")
			#allowed_enemies = [&"projectile_enemy", &"turret", &"gold_enemy", &"segment"]
		#7: # 3:30 - 4:00 
			#hp_multiplier = 2.75
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#8: # 4:00 - 4:30
			#hp_multiplier = 3.0
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#8: # 4:30 - 5:00
			#hp_multiplier = 3.5
			#damage_multiplier = 1.75
			#spawn_rate_multiplier = 2.0
		#_: # (increase by 10% of everything each 30 seconds :thinking: )
			#hp_multiplier *= 1.1
			#damage_multiplier *= 1.1
			#spawn_rate_multiplier *= 1.1
			## REMEMBER TO ADD EVERY SINGLE EXISTING ENEMY HERE:
			#allowed_enemies = [&"projectile_enemy", &"turret", &"gold_enemy", &"segment"] 
		_: # (increase by 10% of everything each 30 seconds :thinking: )
			# TODO kill all enemies when portal spawns.
			spawn_portal(StageConfig.Keys.TestBossFight)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
			# REMEMBER TO ADD EVERY SINGLE EXISTING ENEMY HERE:
			allowed_enemies = [] 
	
