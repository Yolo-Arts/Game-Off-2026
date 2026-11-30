extends Control

func _ready() -> void:
	SkillTreeUpgrades.complete_active_scene_item()
	



func _on_keep_playing_btn_pressed():
	EventSystem.STA_change_stage.emit(StageConfig.Keys.UpgradeView)
