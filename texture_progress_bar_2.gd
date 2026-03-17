extends TextureProgressBar


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../../Player".foodUpdate.connect(update)
	update()




func update():
	value = $"../../Player".food
