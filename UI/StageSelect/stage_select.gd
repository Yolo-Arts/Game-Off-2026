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
	stage_one_btn.mouse_entered.connect(_on_button_hover)
	stage_two_btn.mouse_entered.connect(_on_button_hover)
	stage_three_btn.mouse_entered.connect(_on_button_hover)
	stage_endless_btn.mouse_entered.connect(_on_button_hover)
	
	stage_one_btn.mouse_exited.connect(_on_button_exit_hover)
	stage_two_btn.mouse_exited.connect(_on_button_exit_hover)
	stage_three_btn.mouse_exited.connect(_on_button_exit_hover)
	stage_endless_btn.mouse_exited.connect(_on_button_exit_hover)
	
	animate_stage_select_container()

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
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Main)

func _on_stage_two_btn_pressed():
	animate_stage_select_container(true)
	EventSystem.close_skill_tree.emit()
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Stage2)


func _on_stage_three_btn_pressed():
	pass # Replace with function body.


func _on_stage_endless_btn_pressed():
	pass # Replace with function body.

func _on_button_hover() -> void:
	pass

func _on_button_exit_hover() -> void:
	pass
