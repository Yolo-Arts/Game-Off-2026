@tool
extends URLButotn
var tween: Tween
@onready var texture_rect: TextureRect = $TextureRect

func _ready() -> void:
	super()

func _on_mouse_entered():
	super()
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(texture_rect, "self_modulate:a", 1.0, 1.0)
	
func _on_mouse_exited() -> void:
	super()
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(texture_rect, "self_modulate:a", 0.0, 1.0)
