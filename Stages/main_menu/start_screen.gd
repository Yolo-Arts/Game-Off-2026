extends Control

var main_tscn = "uid://cqguftua63irx"

func _ready() -> void:
	EventSystem.MUS_play_music.emit(MusicConfig.Keys.BGMPlaceHolder)
	TransitionManager.play_fade_in_black()
	
	Globals.current_stage = StageConfig.Keys.MainMenu

func _on_play_btn_pressed() -> void:
	process_mode = PROCESS_MODE_DISABLED
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Main)


func _on_options_btn_pressed() -> void:
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.SettingsMenu)

func _on_quit_btn_pressed() -> void:
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	get_tree().quit()


func _on_skill_tree_button_pressed():
	process_mode = PROCESS_MODE_DISABLED
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	EventSystem.STA_change_stage.emit(StageConfig.Keys.UpgradeView)


func _on_reset_save_button_pressed():
	SaveManager.reset_save_data()


func _on_tutorial_btn_pressed():
	process_mode = PROCESS_MODE_DISABLED
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Tutorial)
	pass # Replace with function body.


func _on_credits_button_pressed():
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.Credits)
