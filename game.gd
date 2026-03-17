extends Node2D

var enemy_inst = preload("res://enemy.tscn")
var enemies
const spawn_position = Vector2(-1061, -154)

func _ready():
	$Timer.start()
	
func _process(delta):
	enemies = get_tree().get_nodes_in_group("enemies")

func _on_timer_timeout() -> void:
	var new_enemy = enemy_inst.instantiate()
	new_enemy.position = spawn_position
	add_child(new_enemy)
	
