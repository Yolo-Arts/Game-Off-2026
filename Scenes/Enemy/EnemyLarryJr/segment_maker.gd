class_name SegmentMaker extends Node2D

@export var segment_scene: PackedScene
@export var segment_range: Vector2i = Vector2i(6, 10)
@export var distance_between: float = 64
@export var enemy_stats: EnemyStats
@export var spawn_animation_data: EnemySpawnAnimationTextureData
@export var head_spawn_animation_data: EnemySpawnAnimationTextureData
@export var spawn_animation_scene: PackedScene

func _ready() -> void:
	
	var player: Player = get_tree().get_first_node_in_group(&"player")
	var reserved_positions: Array[Vector2] = []
	
	if not player:
		queue_free()
		return
	var direction: Vector2 = player.global_position.direction_to(global_position)
	var anims: Array[EnemySpawnAnimation] = []
	var number_of_segments: int = randi_range(segment_range.x, segment_range.y)
	for i in range(number_of_segments):
		var anim := spawn_animation_scene.instantiate() as EnemySpawnAnimation
		anims.append(anim)
		add_child(anim)
		anim.global_position = global_position + (direction * distance_between * i)
		reserved_positions.append(anim.global_position)
		var spawn_color: Color = Color.WHITE
		match enemy_stats.shift_color:
			DamageSource.ShiftColor.BLUE:
				spawn_color = MyColors.ENEMY_BLUE
			DamageSource.ShiftColor.RED:
				spawn_color = MyColors.RED
			_:
				spawn_color = Color.WHITE 
		if i == 0:
			anim.animate(head_spawn_animation_data, number_of_segments, spawn_color)
		else:
			anim.animate(spawn_animation_data, number_of_segments, spawn_color)

		if anim.particles:
			anim.particles.reparent(self)
			anim.particles.finished.connect(anim.particles.queue_free)
		await anim.finished
	for anim in anims:
		anim.queue_free()
	spawn_segments(number_of_segments, reserved_positions)


func _physics_process(delta: float) -> void:
	pass

func spawn_segments(number_of_segments: int, positions: Array[Vector2]) -> void:
	var segments: Array[Segment]
	var player: Player = get_tree().get_first_node_in_group(&"player") as Player
	
	if not player:
		queue_free()
		return
	for i in range(number_of_segments):
		var next_segment: Segment = segment_scene.instantiate() as Segment
		if not next_segment:
			queue_free()
			return
		next_segment.global_position = positions[i]
		next_segment.enemy_stats = enemy_stats.duplicate()
		
		segments.append(next_segment)
		get_parent().add_child(next_segment)
		next_segment.force_update_transform()
	for i in range(segments.size()):
		var segment: Segment = segments[i]
		if i != 0:
			segment.ahead_segment = segments[i - 1]
		if i != segments.size() - 1:
			segment.behind_segment = segments[i + 1]
		segment.setup_segment(true)
	
	if segments[0] is BossSegment:
		for i in range(segments.size()):
			for j in range(i + 1, segments.size()):
				segments[i].add_collision_exception_with(segments[j])
		var head: BossSegment = segments[0] as BossSegment
		head.state_machine.initialize(head, &"roam")
		
		
		
