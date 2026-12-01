extends Node2D

@onready var currency_count_container = %CurrencyCountContainer
@export var currency_count_control: PackedScene
@onready var skill_tree = %SkillTree

func _ready() -> void:
	EventSystem.MUS_play_music.emit(MusicConfig.Keys.MenuMusicLoop)
	SaveManager.save_data()
	setup_currency_count_container(Currencies._by_type)
	Globals.current_stage = StageConfig.Keys.UpgradeView
	EventSystem.close_skill_tree.connect(close_skill_tree)

func setup_currency_count_container(dict: Dictionary) -> void:
	for key in dict:
		var currency_count_control_scene = currency_count_control.instantiate() as CurrencyCountControl
		currency_count_container.add_child(currency_count_control_scene)
		
		#currency_count_control_scene._data = Currencies._by_type[key]
		currency_count_control_scene.inject_data(dict[key])


func _on_back_to_main_menu_button_pressed():
	EventSystem.STA_change_stage.emit(StageConfig.Keys.MainMenu)
	#await skill_tree.close()
	close_skill_tree()


func _on_play_button_pressed():
	#EventSystem.STA_change_stage.emit(StageConfig.Keys.Main)
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.StageSelect)
	#skill_tree.close()


func _on_increase_currency_pressed():
	Currencies.cheat_add_currency()


func _on_reset_upgrades_pressed() -> void:
	SkillTreeUpgrades.reset()

func close_skill_tree() -> void:
	skill_tree.close()


func _on_bankrupt_btn_pressed():
	Currencies.go_bankrupt()


func _on_options_btn_pressed():
	EventSystem.BUL_create_bulletin.emit(BulletinConfig.Keys.SettingsMenu)
