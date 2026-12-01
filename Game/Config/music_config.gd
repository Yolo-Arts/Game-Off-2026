class_name MusicConfig

enum Keys {
	BGMPlaceHolder,
	BGMPlaceHolder2,
	MainMusicLoop,
	MenuMusicLoop,
	BossMusicLoop,
	BossMusicFsian,
}

const FILE_PATHS := {
	Keys.BGMPlaceHolder: "uid://c8qwwlsgbawma",
	Keys.BGMPlaceHolder2: "uid://667o5f6jdulq",
	Keys.MainMusicLoop: "uid://qxo0miupctmo",
	Keys.MenuMusicLoop: "uid://deek8s3i84itr",
	#Keys.BossMusicLoop: "uid://k2b1a6keh3p8",
	Keys.BossMusicLoop: "uid://53ewkqukuj8c",
	Keys.BossMusicFsian: "uid://coa6tifm8sfuo",
}

static func get_audio_stream(key:Keys) -> AudioStream:
	return load(FILE_PATHS.get(key))
