extends Control

var main_tscn = "uid://cqguftua63irx"
@onready var play_btn_stopper_color_rect = %PlayBtnStopperColorRect

func _ready() -> void:
	EventSystem.MUS_play_music.emit(MusicConfig.Keys.MenuMusicLoop)
	TransitionManager.play_fade_in_black()
	
	Globals.current_stage = StageConfig.Keys.MainMenu
	# TODO ADD TITLE ONE SHOT
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.TitleOneShot)
	
	setup_play_button()
	

func setup_play_button() -> void:
	if SaveManager.data.played_tutorial == false:
		play_btn_stopper_color_rect.visible = true
	else:
		play_btn_stopper_color_rect.visible = false
	
	play_btn_stopper_color_rect.visible = not SaveManager.data.played_tutorial

func _on_play_btn_pressed() -> void:
	process_mode = PROCESS_MODE_DISABLED
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	
	if SaveManager.data.played_game_once == false:
		EventSystem.STA_change_stage.emit(StageConfig.Keys.Main)
	else:
		EventSystem.STA_change_stage.emit(StageConfig.Keys.UpgradeView)


func _on_options_btn_pressed() -> void:
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.SettingsMenu)

func _on_quit_btn_pressed() -> void:
	#EventSystem.SFX_play_sfx.emit(SFXConfig.Keys.MenuBtnPressed)
	get_tree().quit()


func _on_reset_save_button_pressed():
	SaveManager.reset_save_data()
	EventSystem.STA_change_stage.emit(StageConfig.Keys.MainMenu)


func _on_tutorial_btn_pressed():
	process_mode = PROCESS_MODE_DISABLED
	EventSystem.STA_change_stage.emit(StageConfig.Keys.Tutorial)
	pass # Replace with function body.


func _on_credits_button_pressed():
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.Credits)


func _on_complete_tutorial_btn_pressed():
	SaveManager.data.played_tutorial = true
	SaveManager.data.played_game_once = true
	SaveManager.save_data()
	EventSystem.STA_change_stage.emit(StageConfig.Keys.MainMenu)
	
