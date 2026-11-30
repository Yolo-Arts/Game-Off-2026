extends Node2D
class_name DeathEffect

@onready var cpu_particles: CPUParticles2D = $CPUParticles2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func setup_from_animated_sprite(anim_sprite: AnimatedSprite2D) -> void:
	if anim_sprite == null or anim_sprite.sprite_frames == null:
		return
	
	cpu_particles.material = anim_sprite.material
	cpu_particles.texture = anim_sprite.sprite_frames.get_frame_texture(
		anim_sprite.animation,
		anim_sprite.frame
	)

func activate() -> void:
	visible = true
	cpu_particles.restart()
	cpu_particles.emitting = true
	animation_player.stop()
	animation_player.play("default")

func deactivate() -> void:
	visible = false
	cpu_particles.emitting = false
	animation_player.stop()
