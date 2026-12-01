extends Label

var parent: TextureProgressBar

func _ready() -> void:
	await get_tree().process_frame
	parent = get_parent() as TextureProgressBar
	text = "%s%%" % (ceili(parent.ratio * 100))
	parent.value_changed.connect(func(_val: float):
		text = "%s%%" % ceili(parent.ratio * 100))
		
		
