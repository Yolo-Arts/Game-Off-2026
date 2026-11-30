class_name DifficultyManager extends Node

@export var time_manager: TimeManager
const PORTAL = preload("uid://cewkb000ccbmj")

var hp_multiplier: float = 1.0
var damage_multiplier: float = 1.0
var spawn_rate_multiplier: float = 1.0
var allowed_enemies: Array[StringName] = []

func _ready() -> void:
	if time_manager:
		time_manager.tier_changed.connect(on_tier_changed)
		
		if time_manager.current_tier >= 0:
			on_tier_changed(time_manager.current_tier)

func on_tier_changed(tier: int) -> void:
	match tier:
		0: # 0:00 - 0:30
			hp_multiplier = 1.0
			damage_multiplier = 1.0
			spawn_rate_multiplier = 1.0
			allowed_enemies = [&"gold_enemy", &"explosion_enemy", &"testenemy"]
		#1: # 0:30 - 1:00
			#hp_multiplier = 1.1
			#damage_multiplier = 1.1
			#spawn_rate_multiplier = 1.2
		#2: # 1:00 - 1:30
			#hp_multiplier = 1.25
			#damage_multiplier = 1.25
			#spawn_rate_multiplier = 1.4
			#unlock_enemy(&"turret")
			#allowed_enemies = [&"turret", &"gold_enemy"]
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
			spawn_portal(StageConfig.Keys.MainMenu)
			hp_multiplier *= 1.1
			damage_multiplier *= 1.1
			spawn_rate_multiplier = 0
			# REMEMBER TO ADD EVERY SINGLE EXISTING ENEMY HERE:
			allowed_enemies = [] 

func unlock_enemy(enemy_id: StringName) -> void:
	var data: EnemyData = EnemySources.get_enemy_data(enemy_id)
	if data != null and not data.unlocked:
		data.unlocked = true

func spawn_portal(scene_to_change_to: StageConfig.Keys) -> void:
	var portal_scene := PORTAL.instantiate()
	var portal_folder = get_tree().get_first_node_in_group(&"portal_folder")
	
	portal_folder.add_child(portal_scene)
	portal_scene.stage_to_change_to = scene_to_change_to
	
	
