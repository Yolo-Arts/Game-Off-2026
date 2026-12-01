class_name HandBoss extends Boss

@export var projectile_data: ProjectileData

const BLUE_LERP: float = 0.0
const RED_LERP: float = 1.0
var color_tween: Tween
@export var color_change_time: float = 10.0
var color_change_timer: float  = 5.0
@export var next_bullet_pattern_time: float = 5.0
var next_bullet_pattern_timer: float = 0.0

@onready var animation_shake: ShakyNode2D = $AnimationShake
var in_bullet_pattern: bool = false


func change_color(time: float = 1.0) -> void:
	if color_tween:
		color_tween.kill()
	var target_color: DamageSource.ShiftColor =  DamageSource.ShiftColor.BLUE if enemy_stats.shift_color == DamageSource.ShiftColor.RED \
	else DamageSource.ShiftColor.RED
	color_tween = create_tween()
	enemy_stats.shift_color = DamageSource.ShiftColor.NONE
	var target_lerper: float = BLUE_LERP if target_color == DamageSource.ShiftColor.BLUE else RED_LERP
	color_tween.tween_method(
		func(val: float) -> void: enemy_sprite.material.set_shader_parameter("lerper", val),
		enemy_sprite.material.get_shader_parameter("lerper"),
		target_lerper,
		time
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	animation_shake.force += 5.0
	await color_tween.finished
	enemy_stats.shift_color = target_color

func all_directions() -> void:
	in_bullet_pattern = true
	var div: int = 12
	var sets: int = 20.0
	var speed: int = 500
	
	var starting_angle: float = 0.0
	for i in range(sets):
		animation_shake.force = 5.0
		var angle_increment: float = TAU / div
		if (i+1) % 4 == 0:
			starting_angle = randf_range(0, TAU)
		for j in range(div):
			spawn_bullet(Vector2.from_angle(starting_angle + angle_increment * j).normalized(), speed, Vector2.ONE, enemy_stats.shift_color)
		await get_tree().create_timer(0.5).timeout
	in_bullet_pattern = false

func take_damage(damage_source: DamageSource, propogating: bool = false) -> void:
	super(damage_source)
	EventSystem.update_boss_healthbar_component.emit()

func _physics_process(delta: float) -> void:
	color_change_timer = max(0.0, color_change_timer - delta)
	if color_change_timer <= 0.0:
		change_color()
		color_change_timer = color_change_time
	if not in_bullet_pattern:
		next_bullet_pattern_timer = max(0.0, next_bullet_pattern_timer - delta)
		if next_bullet_pattern_timer <= 0.0:
			do_next_bullet_pattern()
		

	
func do_next_bullet_pattern() -> void:
	if in_bullet_pattern:
		return
	next_bullet_pattern_timer = next_bullet_pattern_time
	var ratio: float = health_component.current_health / health_component.max_health
	print(ratio)
	if ratio > 0.75:
		all_directions()
	elif ratio > 0.5:
		pass
	elif ratio > 0.25:
		pass
	else:
		pass


func spawn_bullet(direction: Vector2, speed: float = projectile_data.speed, _scale: Vector2 = projectile_data.scale, shift_color: DamageSource.ShiftColor = DamageSource.ShiftColor.NONE, pos: Vector2 = global_position) -> void:
	var bullet: EnemyBullet = projectile_pool.get_obj() as EnemyBullet
	var proj_data := projectile_data.duplicate()
	proj_data.shift_color = shift_color if shift_color != DamageSource.ShiftColor.NONE else [DamageSource.ShiftColor.RED, DamageSource.ShiftColor.BLUE].pick_random()
	proj_data.speed = speed
	proj_data.scale = _scale
	proj_data.direction = direction
	bullet.global_position = pos
	bullet.setup(proj_data)
