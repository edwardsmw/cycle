extends Camera2D

func _process(delta):
	self.position = $"../Player".position
