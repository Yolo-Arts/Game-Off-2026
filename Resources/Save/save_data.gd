extends Resource
class_name SaveData

@export var application_version: String
@export var time_played: float = 0.0

# Dictionary[Enums.CurrencyType, int]
@export var currency_amounts: Dictionary = {}

# Dictionary[String, UpgradeSaveData]
@export var upgrade_save_data: Dictionary = {}

@export var stage_two_unlocked: bool = false
@export var stage_three_unlocked: bool = false
@export var endless_unlocked: bool = false

@export var played_tutorial: bool = false
@export var played_game_once: bool = false
