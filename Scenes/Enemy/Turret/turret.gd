class_name Turret extends Enemy

@export var bullet_scene: PackedScene 
@export var projectile_data: ProjectileData
@export var fire_interval: float = 2.0
@export var bullet_speed: float = 400.0
@export var bullet_damage: float = 10.0

@onready var marker_2d: Marker2D = %Marker2D
# TODO Add shoot turret enemy animation perchance.
#@onready var animation_player: AnimationPlayer = $AnimationPlayer

var path_follow: PathFollow2D = null
var player_target: Player = null
var shoot_timer: Timer

func _ready() -> void:
	super._ready()
	
	can_set_enemy_shift_speed = false
	movement_component.current_speed = enemy_stats.speed
	
	if get_parent() is PathFollow2D:
		path_follow = get_parent()
		path_follow.rotates = false
	
	player_target = get_tree().get_first_node_in_group("player") as Player
	
	shoot_timer = Timer.new()
	shoot_timer.wait_time = fire_interval
	shoot_timer.autostart = true
	shoot_timer.timeout.connect(shoot_projectile)
	add_child(shoot_timer)
	movement_component.set_physics_process(false)


func update_dimension_speed(color: DamageSource.ShiftColor) -> void:
	pass

func _physics_process(delta: float) -> void:
	move_along_border(delta)
	look_at_player()

func move_along_border(delta: float) -> void:
	if path_follow:
		path_follow.progress += movement_component.current_speed * delta

func look_at_player() -> void:
	look_at(player_target.global_position)

func shoot_projectile() -> void:
	if not is_instance_valid(player_target) or bullet_scene == null or dead:
		return
	
	#if animation_player and animation_player.has_animation("shoot"):
		#animation_player.play("shoot")
	
	var bullet := bullet_scene.instantiate() as BulletProjectile
	
	var base_stats: ProjectileData = projectile_data 
	if base_stats == null:
		push_error("Turret bullet has no ProjectileData assigned.")
		bullet.queue_free()
		return
	
	var stats := base_stats.duplicate() as ProjectileData
	stats.direction = (player_target.global_position - marker_2d.global_position).normalized()
	stats.shift_color = enemy_stats.shift_color
	stats.enemy = true
	
	bullet.setup(stats)
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = marker_2d.global_position
