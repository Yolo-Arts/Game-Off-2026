extends BossFightTemplateScene

@onready var arena = %Arena

@export var arena_corners: int = 8
@export var arena_radius: float = 1600.0


func _ready() -> void:
	super()
	
	Globals.current_stage = StageConfig.Keys.TestBossFight
	
	setup_arena()

func setup_arena() -> void:
	arena.global_position = Vector2.ZERO
	arena.resize_arena(arena_corners, arena_radius)
	
	if player:
		player.global_position = arena.global_position
