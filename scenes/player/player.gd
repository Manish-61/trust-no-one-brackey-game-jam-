extends CharacterBody2D

const max_speed = 400
const acceleration = 200
const friction = 5000

var input = Vector2.ZERO

func _physics_process(delta):
	player_movement(delta)
	look_at(get_global_mouse_position()) #rotate towards mouse cursor

func get_input():
	input = Input.get_vector("Left","Right","Up","Down") * max_speed
	return input.normalized()
	
func player_movement(delta):
	input = get_input()
	
	if input == Vector2.ZERO:
		if velocity.length() > (friction * delta):
			velocity -= velocity.normalized() * (friction * delta) #slowly reduce speed (not a full stop)
		else:
			velocity = Vector2.ZERO #if velocity is under friction, make a full stop
	else:
		velocity += (input * acceleration * delta)
		velocity = velocity.limit_length(max_speed)
	move_and_slide()
