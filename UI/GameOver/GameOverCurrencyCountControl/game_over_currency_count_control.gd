extends VBoxContainer

@onready var currency_icon = %CurrencyIcon
@onready var currency_label = %CurrencyLabel

const GEARS = preload("uid://cwd7w8v22ql0w")
const STAR = preload("uid://ceibgev1vriol")
const HEART = preload("uid://dmkfpsh67v5ma")


var _current_value: int = -1
var _data: CurrencyData

func _ready() -> void:
	initial_setup()

func inject_data(data: CurrencyData) -> void :
	_data = data

func initial_setup() -> void:
	await get_tree().process_frame
	_current_value = _data.amount
	
	match _data.type:
		Enums.CurrencyType.GEAR:
			currency_icon.texture = GEARS
		Enums.CurrencyType.STAR:
			currency_icon.texture = STAR
		Enums.CurrencyType.HEART:
			currency_icon.texture = HEART
	
	if _data.amount < 1:
		visible = false
	currency_label.text = add_spaces_to_number("%d" % _current_value)
	currency_icon.modulate = _data.color

func add_spaces_to_number(number: String) -> String:
	var text_string: String = number
	var i = 0
	var space_index = 3 + 4 * i
	while text_string.length() > space_index:
		text_string = text_string.insert(text_string.length() - space_index, " ")
		i += 1
		space_index = 3 + 4 * i
	return text_string
