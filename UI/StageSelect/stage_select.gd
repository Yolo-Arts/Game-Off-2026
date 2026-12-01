extends Bulletin

@onready var stage_one_btn = %StageOneBtn
@onready var stage_two_btn = %StageTwoBtn
@onready var stage_three_btn = %StageThreeBtn
@onready var stage_endless_btn = %StageEndlessBtn

@onready var lock_overlay_1 = %LockOverlay1
@onready var lock_icon_1 = %LockIcon1
@onready var lock_overlay_2 = %LockOverlay2
@onready var lock_icon_2 = %LockIcon2
@onready var lock_overlay_3 = %LockOverlay3
@onready var lock_icon_3 = %LockIcon3

@onready var stage_select_margin_container = %StageSelectMarginContainer

func _ready() -> void:
	update_lock_states()
	animate_stage_select_container()

func update_lock_states() -> void:
	var save_data: SaveData = SaveManager.data
	
	# Stage 2 unlock
	var s2_unlocked: bool = save_data.stage_two_unlocked
	lock_overlay_1.visible = not s2_unlocked
	lock_icon_1.visible = not s2_unlocked
	stage_two_btn.disabled = not s2_unlocked
	
	# Stage 3 unlock
	var s3_unlocked: bool = save_data.stage_three_unlocked
	lock_overlay_2.visible = not s3_unlocked
	lock_icon_2.visible = not s3_unlocked
	stage_three_btn.disabled = not s3_unlocked
	
	# Endless unlock
	var endless_unlocked: bool = save_data.endless_unlocked
	lock_overlay_3.visible = not endless_unlocked
	lock_icon_3.visible = not endless_unlocked
	stage_endless_btn.disabled = not endless_unlocked

func animate_stage_select_container(reversed: bool = false) -> void:
	var tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_ELASTIC)
	
	if not reversed:
		tween.tween_property(stage_select_margin_container, "offset_transform_scale", Vector2.ONE, 0.5).from(Vector2(1.0, 0.0))
	else:
		tween.tween_property(stage_select_margin_container, "offset_transform_scale", Vector2(1.0, 0.0), 0.5).from(Vector2(1.0, 1.0))
		tween.tween_callback(func() -> void: EventSystem.BUL_destroy_bulletin.emit(BulletinConfig.Keys.StageSelect))


func _on_back_btn_pressed():
	animate_stage_select_container(true)

func _on_stage_one_btn_pressed():
	animate_stage_select_container(true)
	EventSystem.close_skill_tree.emit()
	button_clicked_animation(stage_one_btn)
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Main)
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.ButtonPressed)

func _on_stage_two_btn_pressed():
	animate_stage_select_container(true)
	EventSystem.close_skill_tree.emit()
	button_clicked_animation(stage_two_btn)
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Stage2)
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.ButtonPressed)


func _on_stage_three_btn_pressed():
	animate_stage_select_container(true)
	button_clicked_animation(stage_three_btn)
	EventSystem.close_skill_tree.emit()
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Stage3)
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.ButtonPressed)
	

func _on_stage_endless_btn_pressed():
	animate_stage_select_container(true)
	button_clicked_animation(stage_endless_btn)
	EventSystem.close_skill_tree.emit()
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.ButtonPressed)
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Endless)


func button_clicked_animation(btn: TextureButton) -> void:
	Jumper.jump(btn, Vector2.UP, 8, 0.1)

func _on_button_hover(btn: TextureButton) -> void:
	EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.ButtonHovered)
	var tween: Tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_ELASTIC)
	
	tween.tween_property(btn, "offset_transform_scale", Vector2(1.05, 1.05), 0.2)
	


func _on_button_exit_hover(btn: TextureButton) -> void:
	var tween: Tween = create_tween()
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_trans(Tween.TRANS_ELASTIC)
	
	tween.tween_property(btn, "offset_transform_scale", Vector2(1.0, 1.0), 0.2)


func _on_stage_one_btn_mouse_entered():
	_on_button_hover(stage_one_btn)


func _on_stage_two_btn_mouse_entered():
	_on_button_hover(stage_two_btn)



func _on_stage_three_btn_mouse_entered():
	_on_button_hover(stage_three_btn)


func _on_stage_endless_btn_mouse_entered():
	_on_button_hover(stage_endless_btn)


func _on_stage_one_btn_mouse_exited():
	_on_button_exit_hover(stage_one_btn)


func _on_stage_two_btn_mouse_exited():
	_on_button_exit_hover(stage_two_btn)


func _on_stage_three_btn_mouse_exited():
	_on_button_exit_hover(stage_three_btn)


func _on_stage_endless_btn_mouse_exited():
	_on_button_exit_hover(stage_endless_btn)
