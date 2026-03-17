extends CharacterBody2D

signal poopUpdate
signal foodUpdate

signal poopAction
signal action

@export var poop = 0
@export var food = 100
@export var currency = 0

const poop_reward = 100
var on_toilet = false

var door_interact = false
func _on_area_2d_body_entered(body: Node2D) -> void:	# can interact with door
	door_interact = true
	
func _on_area_2d_body_exited(body: Node2D) -> void:
	door_interact = false
	
func _on_toilet_body_entered(body: Node2D) -> void:
	on_toilet = true

func _on_toilet_body_exited(body: Node2D) -> void:
	on_toilet = false
	
func number_two():
	poop = 0
	poopUpdate.emit()
	poopAction.emit()
	
	if !on_toilet:
		print("dead: shit pants")
	else:
		currency += poop_reward
	
func _ready():
	poop = 0
	food = 100
	poopUpdate.emit()
	foodUpdate.emit()
	$Timer_food.start()
	
func _process(delta):
	if food == 0:
		print("dead: starvation")
		pass
	
	if poop == 100:
		number_two()
	
	if Input.is_action_just_pressed("poop"):
		if poop > 1:
			number_two()
			
	if Input.is_action_just_pressed("interact"):	# open/close the door
		if door_interact:
			$"../StaticBody2D".interact()

func _physics_process(delta):
#	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x = Vars.walk_speed
	elif Input.is_action_pressed("move_left"):
		velocity.x = Vars.walk_speed * -1
	else:
		if is_on_floor():
			velocity.x = 0
	if not is_on_floor():
		velocity.y += Vars.grav * delta
		
	if Input.is_action_pressed("jump"):
		if is_on_floor():
			velocity.y = Vars.jump_power
		
	move_and_slide()
	
func _on_timer_timeout() -> void:
	food -= 0.1
	foodUpdate.emit()

	poop += 0.5
	poopUpdate.emit()
	
func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		print("dead")
