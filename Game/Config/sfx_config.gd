class_name SFXConfig

enum Keys {
	MenuBtnPressed,
	NormalButtonPressed,
	UISFXTest,
	ButtonPressed,
	ButtonHovered,
	PlayerShoot,
	PlayerDeath,
	PlayerRam,
	GearCurrencyCollect,
	EnemySpawn,
	MetalHit,
	ItemPickup,
	MissileExplosion,
	HeartBeat,

	PickFuel,
	ProjectileHit,
	TitleOneShot,
	BuyUpgrade,
	CannotBuyUpgrade,
	Dash
}

const FILE_PATHS := {
	Keys.MenuBtnPressed: "uid://bddgp4rr8y56e",
	Keys.NormalButtonPressed: "uid://5lr77gteyirm",
	Keys.UISFXTest: "uid://bt5qxyher3fsk",
	#Keys.ButtonPressed: "res://Audio/UIBtnSFX/button_sfx/KEY_PRESS_007.wav",
	Keys.ButtonPressed: "res://Audio/UIBtnSFX/button_sfx/CLICK_003.wav",
	Keys.ButtonHovered: "res://Audio/UIBtnSFX/button_sfx/CLICK_002.wav",
	
	Keys.PlayerShoot: "res://Audio/GameSFX/ShootSFX/shoot_sfx.sfxr",
	Keys.PlayerDeath: "res://Audio/GameSFX/Player/player_death.sfxr",
	Keys.PlayerRam: "res://Audio/GameSFX/Player/sfx_player_hit.ogg",
	
	Keys.GearCurrencyCollect: "res://Audio/GameSFX/Pickups/sfx_currency_pickup.ogg",
	Keys.EnemySpawn: "res://Audio/GameSFX/Enemy/sfx_enemy_spawn_small.wav",
	Keys.MetalHit: "res://Audio/GameSFX/ShootSFX/sfx_metal_hitsound.wav",
	Keys.ItemPickup: "res://Audio/SFX_Resources/GameOverCurrencyAcquiredRandomizer.tres",
	Keys.MissileExplosion: "res://Audio/GameSFX/ShootSFX/missile_explosion.sfxr",
	Keys.HeartBeat: "uid://c253knlfuit1c",

	Keys.PickFuel: "uid://dmjdxa2tlfkht",
	Keys.ProjectileHit: "uid://dbf17on7qvd1e",

	Keys.TitleOneShot: "uid://bqjh3l356gr5a",
	Keys.BuyUpgrade: "uid://0btgry2vpsxp",
	Keys.CannotBuyUpgrade: "uid://qs8oe1aakisl",
	Keys.Dash: "uid://3qda1ij7hlfm",
}

static func get_audio_stream(key:Keys) -> AudioStream:
	return load(FILE_PATHS.get(key))
