extends Node
class_name TimeManager

signal time_updated(time_remaining: float)
signal tier_changed(new_tier: int)
signal time_expired

@export var starting_time: float = 300.0 

# Difficulty increases every 30 seconds
@export var tier_duration: float = 30.0  
@export var time_label: Label

var time_remaining: float = 0.0
var current_tier: int = -1
var is_running: bool = false

func _ready() -> void:
	time_remaining = starting_time
	_update_ui()
	EventSystem.player_spawned.connect(_on_player_spawned)
	EventSystem.player_died.connect(stop_timer)
	
	if get_tree().get_first_node_in_group("player") != null:
		start_timer()

func _on_player_spawned(_player: Player) -> void:
	start_timer()

func start_timer() -> void:
	time_remaining = starting_time
	current_tier = -1
	is_running = true
	_check_difficulty_tier()

func stop_timer() -> void:
	is_running = false

func _process(delta: float) -> void:
	if not is_running:
		return

	time_remaining = maxf(0.0, time_remaining - delta)
	time_updated.emit(time_remaining)
	_update_ui()
	_check_difficulty_tier()

	if time_remaining <= 0.0:
		is_running = false
		time_expired.emit()

func _check_difficulty_tier() -> void:
	var elapsed: float = starting_time - time_remaining
	var calculated_tier: int = int(elapsed / tier_duration)
	if calculated_tier != current_tier:
		current_tier = calculated_tier
		tier_changed.emit(current_tier)

func _update_ui() -> void:
	if time_label == null:
		return
	var total_seconds: int = ceili(time_remaining)
	var minutes: int = total_seconds / 60
	var seconds: int = total_seconds % 60
	time_label.text = "%02d:%02d" % [minutes, seconds]
