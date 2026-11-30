class_name BulletinConfig

enum Keys{
	PauseMenu,
	SettingsMenu,
	HUD,
	GameOverScreen,
	Credits,
	StageSelect,
}


static func get_bulletin(bulletin_key:Keys) -> Node:
	return load(BULLETIN_PATHS[bulletin_key]).instantiate()


const BULLETIN_PATHS := {
	Keys.PauseMenu : "res://UI/pause_screen.tscn",
	Keys.SettingsMenu : "res://UI/settings_menu.tscn",
	Keys.HUD : "res://UI/prototype_hud.tscn",
	Keys.GameOverScreen: "res://UI/GameOver/game_over_screen.tscn",
	Keys.Credits: "res://UI/Credits/credits_popup.tscn",
	Keys.StageSelect: "uid://dlcd08qb1n3d8",
}
