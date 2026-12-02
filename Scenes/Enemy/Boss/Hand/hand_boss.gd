class_name HandBoss extends Boss


const BLUE_LERP: float = 0.0
const RED_LERP: float = 1.0
var color_tween: Tween
@export var color_change_time: float = 10.0
var color_change_timer: float  = 10.0
@export var next_bullet_pattern_time: float = 5.0
var next_bullet_pattern_timer: float = 5.0

@onready var animation_shake: ShakyNode2D = $AnimationShake
var in_bullet_pattern: bool = false

var stage_one_patterns: Array[Callable] = [all_directions, random_slow]
var stage_two_patterns: Array[Callable] = [all_directions_color, random_fast, spiral_easy]
var stage_three_patterns: Array[Callable] = [all_directions_color, random_fast_color, spiral_hard]
var stage_four_patterns: Array[Callable] = [random_fast_color, spiral_harder]

func change_color(time: float = 1.0) -> void:
	if color_tween:
		color_tween.kill()
	var target_color: DamageSource.ShiftColor =  DamageSource.ShiftColor.BLUE if enemy_stats.shift_color == DamageSource.ShiftColor.RED \
	else DamageSource.ShiftColor.RED
	color_tween = create_tween()
	enemy_stats.shift_color = DamageSource.ShiftColor.NONE
	target_lerper = BLUE_LERP if target_color == DamageSource.ShiftColor.BLUE else RED_LERP
	color_tween.tween_method(
		func(val: float) -> void: enemy_sprite.material.set_shader_parameter("lerper", val),
		enemy_sprite.material.get_shader_parameter("lerper"),
		target_lerper,
		time
	).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	animation_shake.force += 5.0
	await color_tween.finished
	enemy_stats.shift_color = target_color

func shockwave(dur: float) -> void:
	Juicee.shockwave(self, 0.5, 0.4, dur)

func all_directions() -> void:
	in_bullet_pattern = true
	var div: int = 12
	var sets: int = 30.0
	var speed: int = 500
	animation_shake.force += 5.0
	var starting_angle: float = 0.0
	for i in range(sets):
		shockwave(.25)
		var angle_increment: float = TAU / div
		if (i+1) % 4 == 0:
			starting_angle = randf_range(0, TAU)
		for j in range(div):
			await spawn_bullet(Vector2.from_angle(starting_angle + angle_increment * j).normalized(), speed, Vector2.ONE, enemy_stats.shift_color)
		await get_tree().create_timer(0.25).timeout
	in_bullet_pattern = false

func all_directions_color() -> void:
	in_bullet_pattern = true
	var div: int = 20.0
	var sets: int = 30.0
	var speed: int = 500
	animation_shake.force += 5.0
	var starting_angle: float = 0.0
	var color: DamageSource.ShiftColor = enemy_stats.shift_color
	for i in range(sets):
		shockwave(.25)
		var angle_increment: float = TAU / div
		if (i+1) % 4 == 0:
			starting_angle = randf_range(0, TAU)
			color = DamageSource.ShiftColor.RED if color == DamageSource.ShiftColor.BLUE else DamageSource.ShiftColor.BLUE
		for j in range(div):
			await spawn_bullet(Vector2.from_angle(starting_angle + angle_increment * j).normalized(), speed, Vector2.ONE, color)
		await get_tree().create_timer(0.25).timeout
	in_bullet_pattern = false

func random_slow() -> void:
	in_bullet_pattern = true
	var sets: int = 20
	var num_per: int = 20
	var speed: int = 500
	animation_shake.force += 5.0
	for i in range(sets):
		shockwave(.5)
		for j in range(num_per):
			var dir: Vector2 = Vector2.from_angle(randf_range(0, TAU)).normalized()
			spawn_bullet(dir , speed, Vector2.ONE, enemy_stats.shift_color, global_position + dir * 100.0, 0.5)
			
		await get_tree().create_timer(0.5).timeout
	in_bullet_pattern = false
	
func random_fast() -> void:
	in_bullet_pattern = true
	var sets: int = 20
	var num_per: int = 20
	var speed: int = 800
	animation_shake.force += 5
	for i in range(sets):
		shockwave(.25)
		for j in range(num_per):
			var dir: Vector2 = Vector2.from_angle(randf_range(0, TAU)).normalized()
			spawn_bullet(dir , speed, Vector2.ONE, enemy_stats.shift_color, global_position + dir * 100.0, 0.1)
			
		await get_tree().create_timer(0.25).timeout
	in_bullet_pattern = false

func random_fast_color() -> void:
	in_bullet_pattern = true
	var sets: int = 20
	var num_per: int = 20
	var speed: int = 800
	animation_shake.force += 5
	var color: DamageSource.ShiftColor = enemy_stats.shift_color
	for i in range(sets):
		shockwave(.25)
		if i % 2 == 0:
			color = DamageSource.ShiftColor.BLUE
		else:
			color = DamageSource.ShiftColor.RED
		for j in range(num_per):
			var dir: Vector2 = Vector2.from_angle(randf_range(0, TAU)).normalized()
			spawn_bullet(dir , speed, Vector2.ONE, color, global_position + dir * 100.0, 0.1)
			
		await get_tree().create_timer(0.25).timeout
	in_bullet_pattern = false

func spiral_easy() -> void:
	in_bullet_pattern = true
	var num: int = 300
	var speed: int = 1000
	var angle: float = global_position.angle_to(get_tree().get_first_node_in_group(&"player").global_position)
	var clock: int = 1
	for i in range(num):
		var dir: Vector2 = Vector2.from_angle(angle)
		shockwave(.2)
		for j in range(4):
			spawn_bullet(dir, speed, Vector2.ONE * randf_range(1.0, 2.0), enemy_stats.shift_color, global_position + dir * 200.0)
			dir = dir.rotated(PI/2)
	
		
		angle = angle + clock * PI/30.0
		if i % (num / 2) == 0:
			clock *= -1
		await get_tree().create_timer(0.1).timeout
	in_bullet_pattern = false

func spiral_hard() -> void:
	in_bullet_pattern = true
	var num: int = 300
	var speed: int = 1000
	var angle: float = global_position.angle_to(get_tree().get_first_node_in_group(&"player").global_position)
	var clock: int = 1
	for i in range(num):
		shockwave(.2)
		var dir: Vector2 = Vector2.from_angle(angle)
		for j in range(8):
			spawn_bullet(dir, speed, Vector2.ONE * randf_range(1.0, 2.0), enemy_stats.shift_color, global_position + dir * 200.0)
			dir = dir.rotated(PI/4)
	
		
		angle = angle + clock * PI/30.0
		if i % (num / 2) == 0:
			clock *= -1
		await get_tree().create_timer(0.1).timeout
	in_bullet_pattern = false
	
func spiral_harder() -> void:
	in_bullet_pattern = true
	var num: int = 400
	var speed: int = 1000
	var angle: float = global_position.angle_to(get_tree().get_first_node_in_group(&"player").global_position)
	var clock: int = 1
	for i in range(num):
		shockwave(.2)
		var dir: Vector2 = Vector2.from_angle(angle)
		for j in range(8):
			spawn_bullet(dir, speed, Vector2.ONE * randf_range(1.0, 2.0), enemy_stats.shift_color, global_position + dir * 200.0)
			dir = dir.rotated(PI/4)
	
		
		angle = angle + clock * PI/30.0
		if i % (num / 4) == 0:
			clock *= -1
		await get_tree().create_timer(0.1).timeout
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
	if ratio > 0.75:
		stage_one_patterns.pick_random().call()
	elif ratio > 0.5:
		
		stage_two_patterns.pick_random().call()
	elif ratio > 0.25:
		projectile_data.damage += 20.0
		stage_three_patterns.pick_random().call()
	else:
		stage_four_patterns.pick_random().call()


func spawn_bullet(direction: Vector2, speed: float = projectile_data.speed, _scale: Vector2 = projectile_data.scale, shift_color: DamageSource.ShiftColor = DamageSource.ShiftColor.NONE, pos: Vector2 = global_position, wait: float = 0.0) -> void:
	var bullet: EnemyBullet = projectile_pool.get_obj() as EnemyBullet
	var proj_data := projectile_data.duplicate()
	proj_data.shift_color = shift_color if shift_color != DamageSource.ShiftColor.NONE else [DamageSource.ShiftColor.RED, DamageSource.ShiftColor.BLUE].pick_random()
	proj_data.speed = speed
	proj_data.scale = _scale
	proj_data.direction = direction
	bullet.global_position = pos
	bullet.setup(proj_data)
	bullet.projectile_stats.speed = 0.0
	if not wait == 0.0:
		await get_tree().create_timer(wait).timeout
	bullet.projectile_stats.speed = speed

func die() -> void:
	Globals.beat_boss = true
	SkillTreeUpgrades.complete_active_scene_item()
	#EventSystem.STA_change_stage.emit(StageConfig.Keys.UpgradeView)
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.GameOverScreen, "boss_fight")
	
	if SaveManager.data.stage_three_unlocked == false:
		Currencies.cheat_add_specific_currency(Enums.CurrencyType.HEART, 5)
		Currencies.cheat_add_specific_currency(Enums.CurrencyType.STAR, 25)
		Currencies.cheat_add_specific_currency(Enums.CurrencyType.GEAR, 400)
	
	SaveManager.data.stage_three_unlocked = true
	SaveManager.save_data()
	
	super.die()
