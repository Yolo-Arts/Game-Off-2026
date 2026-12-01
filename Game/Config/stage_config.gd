class_name StageConfig

enum Keys {
	MainMenu,
	Main, # AKA stage one
	UpgradeView,
	TestBossFight,
	HeartBoss,
	LarryBoss,
	Stage2,
	EndScreen,
	Tutorial,
	HandBoss,
	Stage3,
	Endless,
}

static func get_stage(stage_key:Keys) -> Node:
	return load(STAGE_PATHS[stage_key]).instantiate()

const STAGE_PATHS := {
	Keys.MainMenu: "res://Stages/main_menu/start_screen.tscn",
	Keys.Main: "res://Stages/main/main.tscn",
	Keys.UpgradeView: "res://Scenes/UpgradeView/upgrade_view.tscn",
	Keys.Tutorial: "res://Stages/Tutorial/Tutorial_scene.tscn",
	Keys.TestBossFight: "res://Stages/boss_fights/test/test_boss_fight_2.tscn",
	Keys.HeartBoss: "uid://c7nanxoku28we",
	Keys.LarryBoss: "uid://bysod6iwo1r8x",
	Keys.Stage2: "uid://clng8n2lgd1ul",
	Keys.EndScreen: "uid://osxjd3unhior",
	Keys.HandBoss: "uid://lpt785fw3mp8",
	Keys.Stage3: "uid://bhg50db12mtth",
	Keys.Endless: "uid://bgtf2jy5mu1yw",
}
