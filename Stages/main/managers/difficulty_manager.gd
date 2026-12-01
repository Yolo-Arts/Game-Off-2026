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
	# Base class, actually implement it on a per stage basis by extending off of this class and overriding this func
	match tier:
		_:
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
	for enemy in get_tree().get_nodes_in_group(&"enemies"):
		if enemy.has_method(&"die"):
			enemy.die()
		else:
			enemy.queue_free()
	portal_folder.add_child(portal_scene)
	portal_scene.stage_to_change_to = scene_to_change_to
	
	
