extends Node2D
class_name DeathComponent

const DEATH_EFFECT_SCENE: PackedScene = preload("uid://bkfnfm8qavxws")

@export var animated_sprite: Node2D
@export var explosivo: bool = false
func _on_enemy_enemy_killed() -> void:
	spawn_death_animation()

func spawn_death_animation() -> void:
	if owner == null or not owner is Node2D:
		return
	
	var pool := get_tree().get_first_node_in_group("object_pool")
	if pool == null:
		return
	if explosivo:
		ObjectPool.spawn(ObjectPool.explosion_scene, global_position)
	var effect: DeathEffect = pool.spawn(DEATH_EFFECT_SCENE, owner.global_position, 20)
	if effect and animated_sprite:
		effect.setup_from_animated_sprite(animated_sprite)
