extends BossFightTemplateScene

func _ready() -> void:
	EventSystem.MUS_play_music.emit(MusicConfig.Keys.BossMusicFsian)
	TweenManager.camera = camera
	
	EventSystem.player_died.connect(player_died)
	setup_currency_count_container(Currencies._by_type)
	
	Globals.beat_boss = false
	Globals.current_stage = stage_config_key
	
	
	player.state_machine.change_state(&"frozen")
	boss_enemy.process_mode = Node.PROCESS_MODE_DISABLED
	EventSystem.start_boss_cutscene.emit()
	setup_arena()
	cutscene()
