extends Area2D

@export var stage_to_change_to: StageConfig.Keys
var shockwave_time: float = 1.0
func change_scene() -> void:
	EventSystem.STA_change_stage.emit(stage_to_change_to)

func _ready() -> void:
	
	Juicee.shockwave(self, 2.0, 1.0, 1.0)

func _process(delta: float) -> void:
	shockwave_time -= delta
	if shockwave_time <= 0.0:
		Juicee.shockwave(self, 1.0, 0.5, 1.0)
		shockwave_time = 1

func _on_body_entered(body) -> void:
	if body is Player:
		body.can_die = false
		body.process_mode = Node.PROCESS_MODE_DISABLED
		var center := global_position
		var tween: Tween = create_tween()
		tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
		tween.tween_property(body, "scale", Vector2.ZERO, 0.5)
		tween.parallel().tween_property(body, "position", center, 0.5)
		
		change_scene()
