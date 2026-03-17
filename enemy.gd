extends CharacterBody2D
var accel
var direction
const attraction_force = 400
const repulsion_force = 900

func _process(delta):
	pass
	
func _ready():
	accel = 0
	velocity.x = (Vars.walk_speed / 2) * ($"../Player".position.x - self.position.x) / abs($"../Player".position.x - self.position.x)
	add_to_group("enemies")
	
func _physics_process(delta):
	if ($"../Player".position.x - self.position.x):
		direction = ($"../Player".position.x - self.position.x) / abs($"../Player".position.x - self.position.x)
	
	accel = direction * attraction_force * randf_range(0.7, 1.7)
	
#	if $"..".enemies:
#		for n in $"..".enemies:
#			if n.position.x && n != self:
#				var diff = (n.position.x - self.position.x)
#				if diff < 1:
#					var repel_direction = diff / abs(diff)
#					accel += (repulsion_force / (diff * diff)) * -1 if (randf_range(0,1.0) <= 0.5) else 1
					
	if is_on_wall():
		velocity.x = repulsion_force * -1 if (randf_range(0,1.0) <= 0.5) else 1

	velocity.x = clamp(velocity.x + accel * delta, -500, 500)
	
	if not is_on_floor():
		velocity.y += Vars.grav * delta
	
	if is_on_floor():
		if randf_range(0,1) < 0.1:
			velocity.y = Vars.jump_power
	
	move_and_slide()
