extends RigidBody2D

var force = 1500

func _ready():
	var newValue = add(2,5)
	print(newValue)
	
func _physics_process(_delta):	
	if Input.is_action_pressed("move_right"):
		apply_force(Vector2(force,0))
	if Input.is_action_pressed("move_left"):
		apply_force(Vector2(-force,0))
	if Input.is_action_pressed("move_down"):
		apply_force(Vector2(0,force))
	if Input.is_action_pressed("move_up"):
		apply_force(Vector2(0,-force))

func add(value1, value2):
	var intValue = value1 + value2
	return (intValue * 2)
