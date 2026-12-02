class_name Player extends CharacterBody2D

@export var _default_stats: PlayerStats
@onready var item_manager: ItemManager = %ItemManager
@onready var movement_component: PlayerMovementComponent = %MovementComponent
@onready var health_component: PlayerHealthComponent = %HealthComponent
@onready var energy_component: PlayerEnergyComponent = %EnergyComponent
@onready var hitbox: PlayerHitbox = $Hitbox
@onready var state_machine: StateMachine = %StateMachine
@onready var shoot_component: PlayerShootComponent = %ShootComponent
@onready var missile_component: MissileComponent = %MissileComponent

const PLAYER_BLUE = preload("uid://bfyyfydip84o")
const PLAYER_RED = preload("uid://q05o5crt88n5")
@onready var sprite: Sprite2D = %Sprite2D
@onready var left_engine_particles = %LeftEngineParticles
@onready var right_engine_particles = %RightEngineParticles

var can_steer: bool = true
var can_control_speed: bool = true
var can_shift: bool = true
var can_reduce_health: bool = true
var can_shoot: bool = true
var shift_color: DamageSource.ShiftColor = DamageSource.ShiftColor.NONE
var is_dead: bool = false
var is_boosting: bool = false
var can_die: bool = true # For tutorial only

@onready var camera = %Camera2D
@export_group("Camera Look Ahead")
@export var look_ahead_factor: float = 0.2 
@export var max_offset: float = 150.0
@export var look_ahead_smoothing: float = 8.0

func _ready() -> void:
	#EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.HUD)
	EventSystem.player_hit.connect(_on_player_hit)
	EventSystem.player_died.connect(die)
	EventSystem.fuel_picked_up.connect(_on_fuel_pickup)
	EventSystem.energy_picked_up.connect(_on_energy_pickup)
	
	item_manager.setup(self, _default_stats)
	movement_component.setup(self)
	hitbox.setup(self, true)
	
	#await get_tree().process_frame

	energy_component.setup(self)
	state_machine.initialize(self, &"normal")
	shoot_component.setup(self)
	health_component.setup(self)
	missile_component.setup(self)
	
	EventSystem.player_shifted.emit(shift_color)
	shift_active_color()
	EventSystem.player_spawned.emit(self)

func _process(delta: float) -> void:
	update_camera_offset(delta)
	if OS.is_debug_build():
		if Input.is_key_pressed(KEY_I):
			health_component.add_invincibility(&"debug")
		if Input.is_key_pressed(KEY_X):
			health_component.remove_invincibility(&"debug")
	reduce_health(delta)

func update_camera_offset(delta: float) -> void:
	if camera == null or not camera.is_current():
		return

	var viewport_center := get_viewport_rect().size * 0.5
	var mouse_from_center := get_viewport().get_mouse_position() - viewport_center
	var target_offset := (mouse_from_center * look_ahead_factor).limit_length(max_offset)

	var weight := 1.0 - exp(-look_ahead_smoothing * delta)
	camera.offset = camera.offset.lerp(target_offset, weight)

func _on_player_hit(damage_source: DamageSource) -> void:
	if not health_component.take_damage(damage_source): return
	
	if damage_source.damage_type != DamageSource.DamageSourceType.AUTO_DAMAGE:
		Juicee.flicker(self, 0.2, Color(1.0, 1.0, 1.0, 0.49), 0.2)
		TweenManager.camera.shake(0.25, 20, 15)
		if damage_source.source_node != null:
			movement_component.current_knockback += damage_source.knockback * (damage_source.source_node.global_position.direction_to(global_position))
			

func get_current_stats() -> PlayerStats:
	return item_manager.current_stats

func get_default_stats() -> PlayerStats:
	return _default_stats

func shift_active_color() -> void:
	match shift_color:
		DamageSource.ShiftColor.BLUE:
			shift_color = DamageSource.ShiftColor.RED
			#sprite.modulate = Color(1.0, 0.0, 0.0, 1.0)
			sprite.texture = PLAYER_RED
			left_engine_particles.color = Color(1.0, 0.0, 0.0, 1.0)
			right_engine_particles.color = Color(1.0, 0.0, 0.0, 1.0)
		DamageSource.ShiftColor.RED:
			#sprite.modulate = Color(0.169, 0.416, 1.0, 1.0)
			sprite.texture = PLAYER_BLUE
			left_engine_particles.color = Color(0.169, 0.416, 1.0, 1.0)
			right_engine_particles.color = Color(0.169, 0.416, 1.0, 1.0)
			shift_color = DamageSource.ShiftColor.BLUE
		DamageSource.ShiftColor.NONE:
			sprite.texture = PLAYER_BLUE
			left_engine_particles.color = Color(0.169, 0.416, 1.0, 1.0)
			right_engine_particles.color = Color(0.169, 0.416, 1.0, 1.0)
			shift_color = DamageSource.ShiftColor.BLUE

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("shift") and can_shift:
		shift_active_color()
		EventSystem.player_shifted.emit(shift_color)
	#if event.is_action_pressed("Ram") and can_ram():
	#	ram()
	#	energy_component.reduce_energy(get_current_stats().energy_ram_cost)

func can_ram() -> bool:
	return velocity.length() >= get_current_stats().minimum_ram_speed

func reduce_health(delta: float) -> void:
	if not can_reduce_health: return
	
	EventSystem.player_hit.emit(DamageSource.new(get_current_stats().health_usage_per_second * delta, 0.0, DamageSource.DamageSourceType.AUTO_DAMAGE, DamageSource.ShiftColor.NONE, null))
	
func die() -> void:
	if is_dead:
		return
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.PlayerDeath)
	
	is_dead = true
	state_machine.initialize(self, &"frozen")
	
	ObjectPool.spawn(ObjectPool.explosion_scene, global_position)

func _on_fuel_pickup() -> void:
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.PickFuel)
	var fuel_pickup_percentage = get_current_stats().fuel_pickup_amount_percentage
	var max_health = get_current_stats().max_health
	
	health_component.heal(fuel_pickup_percentage*max_health)
	
	return

func _on_energy_pickup() -> void:
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.PickFuel)
	var energy_pickup_amount = get_current_stats().energy_pickup_amount
	
	energy_component.increase_energy(energy_pickup_amount)
	
	return
	
