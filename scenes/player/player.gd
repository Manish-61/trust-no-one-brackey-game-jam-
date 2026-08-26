extends CharacterBody2D

@onready var muzzle: Marker2D = $Muzzle

const BULLET = preload("res://scenes/bullet/bullet.tscn")
const FRICTION = 600

var speed = 200
var max_speed = 200
var acceleration = 50
var input = Vector2.ZERO

func _physics_process(delta):
	player_movement(delta)
	look_at(get_global_mouse_position()) #rotate towards mouse cursor
	rotation -= .2
	
	shoot_gun(delta)

func get_input():
	input = Input.get_vector("Left","Right","Up","Down") * speed
	return input.normalized()

func shoot_gun(delta):
	if Input.is_action_just_pressed("Shoot"):
		var bullet_instance = BULLET.instantiate()
		get_tree().root.add_child(bullet_instance)
		bullet_instance.global_position = muzzle.global_position #spawn at marker position
		bullet_instance.rotation = rotation
		velocity -= velocity.normalized() * (FRICTION * delta) #decrease player speed while shooting
		
	
func player_movement(delta):
	input = get_input()
	
	if input == Vector2.ZERO:
		if velocity.length() > (FRICTION * delta):
			velocity -= velocity.normalized() * (FRICTION * delta) #slowly reduce speed (not a full stop)
		else:
			velocity = Vector2.ZERO #if velocity is under friction, make a full stop
	else:
		velocity += (input * acceleration * delta)
		velocity = velocity.limit_length(max_speed)
	move_and_slide()
