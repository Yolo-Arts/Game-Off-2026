extends Node

signal changed

# Dictionary[Enums.CurrencyType, CurrencyData]
var _by_type: Dictionary = {}
var round_data: Dictionary = {}


func _init() -> void:
	_register(Enums.CurrencyType.GEAR, "Gears", Color(0.78, 0.8, 0.85), 0)
	_register(Enums.CurrencyType.STAR, "Stars", Color(1.0, 0.85, 0.3), 1)
	_register(Enums.CurrencyType.HEART, "Hearts", Color(0.924, 0.114, 0.046, 1.0), 2)

func _ready() -> void:
	SaveManager.data_saved.connect(_on_data_saved)
	SaveManager.data_loaded.connect(_on_data_loaded)

func _register(type: Enums.CurrencyType, display_name: String, color: Color, sprite_index: int) -> void:
	var total_currency := _create_currency(type, display_name, color, sprite_index)
	total_currency.amount_changed.connect(changed.emit)
	_by_type[type] = total_currency
	
	round_data[type] = _create_currency(type, display_name, color, sprite_index)

func _create_currency(type: Enums.CurrencyType, display_name: String, color: Color, sprite_index: int) -> CurrencyData:
	var currency := CurrencyData.new()
	currency.type = type
	currency.name = display_name
	currency.color = color
	currency.sprite_index = sprite_index
	return currency

func _on_data_saved() -> void:
	SaveManager.data.currency_amounts.clear()
	for type: Enums.CurrencyType in _by_type:
		SaveManager.data.currency_amounts[type] = _by_type[type].amount

func _on_data_loaded() -> void:
	for type: Enums.CurrencyType in _by_type:
		var saved_amount: int = SaveManager.data.currency_amounts.get(type, 0)
		_by_type[type].amount = saved_amount
		if saved_amount > 0:
			_by_type[type].is_visible = true
	changed.emit()

func get_currency(type: Enums.CurrencyType) -> CurrencyData:
	return _by_type[type]

func get_all() -> Array[CurrencyData]:
	var result: Array[CurrencyData] = []
	for currency in _by_type.values():
		result.append(currency)
	return result

func get_amount(type: Enums.CurrencyType) -> int:
	return get_currency(type).amount

func add(type: Enums.CurrencyType, value: int) -> void:
	get_currency(type).add(value)
	
	round_data[type].add(value)

## Dictionary[Enums.CurrencyType, int]
func can_afford(prices: Dictionary) -> bool:
	for type in prices:
		if not get_currency(type).can_afford(prices[type]):
			return false
	return true

func try_spend(prices: Dictionary) -> bool:
	var can_spend := true
	
	for type in prices:
		var currency := get_currency(type)
		if not currency.can_afford(prices[type]):
			currency.insufficient_amount_triggered.emit()
			can_spend = false
	
	if not can_spend:
		return false
	
	for type in prices:
		get_currency(type).spend(prices[type])
	
	return true

func reset_round_data() -> void:
	for currency: CurrencyData in round_data.values():
		currency.amount = 0


func cheat_add_currency() -> void:
	add(Enums.CurrencyType.GEAR, 10000)
	add(Enums.CurrencyType.STAR, 10000)
	add(Enums.CurrencyType.HEART, 10000)
	SaveManager.save_data()

func cheat_add_specific_currency(currency_type: Enums.CurrencyType, value_to_add: int) -> void:
	match currency_type:
		Enums.CurrencyType.GEAR:
			add(Enums.CurrencyType.GEAR, value_to_add)
		Enums.CurrencyType.STAR:
			add(Enums.CurrencyType.STAR, value_to_add)
		Enums.CurrencyType.HEART:
			add(Enums.CurrencyType.HEART, value_to_add)
	
	SaveManager.save_data()

func go_bankrupt() -> void:
	for currency: CurrencyData in _by_type.values():
		currency.set_to_zero()
	SaveManager.save_data()
