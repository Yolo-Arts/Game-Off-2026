class_name BulletFolder extends Node2D

var projectile_scene: PackedScene = preload("uid://b8ta3pbmuu251")

func _ready() -> void:
	Enemy.projectile_pool = ObjectPooler.new(100, projectile_scene, self)
