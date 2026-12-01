extends Area2D

@export var stage_to_change_to: StageConfig.Keys

func change_scene() -> void:
	EventSystem.STA_change_stage.emit(stage_to_change_to)


func _on_body_entered(body) -> void:
	if body is Player:
		#body.state_machine.change_state(&"frozen")
		body.health_component.add_invincibility(&"STAGE_OVER")
		body.process_mode = Node.PROCESS_MODE_DISABLED
		
		var center := global_position
		var tween: Tween = create_tween()
		tween.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
		tween.tween_property(body, "scale", Vector2.ZERO, 0.5)
		tween.parallel().tween_property(body, "position", center, 0.5)
		
		change_scene()
