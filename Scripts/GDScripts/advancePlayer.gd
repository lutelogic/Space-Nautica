extends RigidBody2D
#--- 1. Variables and References ---
# this will change the force in which the ufo moves in the inspector 
@export var thrust_force: float = 1200.0
# this will link the script to the nodes built in the scene tree
@onready var anim_tree: AnimationTree = $AnimationTree
# the state machine will act like a remote control for the animation tree map
@onready var state_machine = anim_tree.get("parameters/playback")

func _ready() -> void:
	# Start the spin animation here immediately on a separate track so it never stops
	$AnimationPlayer.play("spinLeft")
	
	# Start the animation tree logic for player 1 using a boolean
	anim_tree.active = true
	#'linear_damp' this will be the air resistance 
	# The higher the number, the quicker the saucer will stop when letting go of a direction
	linear_damp = 3.0
	
func _physics_process(delta: float) -> void:
	# --- 2. This will be the input logic portion ---
	# This will have vector direction for W,A,S,D and arrows
	#It will return a value between -1 and 1 for x and y
	var input_dir := Input.get_vector("ui_up", "ui_left", "ui_right", "ui_down")
	
	#--- 3. This will be the physics logic section ---
	#RigidBodies use forces so if there is input, this is pushing the saucer
	if input_dir!= Vector2.ZERO:
		apply_central_force(input_dir * thrust_force)
		
	#--- 4. This section will handle animation logic ---
	# Linear velocity will be applied because a RigidBody2d might keep sliding
	# even after key press is stopped.  This will allow tilting while still 
	# sliding
	# .normalized() keeps the direction but makes the lenght 1
	var move_direction = linear_velocity.normalized()
	
	# If the saucer is moving faster than 10 pixels per second then...
	if linear_velocity.length() > 10.0 :
		# 1. Updated the 2D tilt Grid to lean in the direction of the velocity
		anim_tree.set("parameters/TiltSpace/blend_position", move_direction)
		
		#2. Tell the control to move to the tilt state
		state_machine.travel("TiltSpace")
	else:
		# If moving in a direction has stopped, play the recoil bounce anim
		state_machine.travel("recoil")
