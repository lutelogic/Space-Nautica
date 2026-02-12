extends Node2D

# This path finds the label floating in the level at the start
@onready var attempts_label = $attempts
# This pathy finds the label inside the HUD layer label
@onready var timer_label = $HUDLayer/timer
# This starts the timer at 0 seconds as a float
var time_elapsed: float = 0.0

func _ready():
	# Shows the current attempt # from global script
	attempts_label.text = "Attempt: " + str(Global.attempts)

func _process(delta):
	#live timer logic
	time_elapsed += delta
	# This will show the time with one decimal
	timer_label.text = "Time: " + str(snapped(time_elapsed, 0.01))
	
func _on_maze_body_exited(_body):
	#Each time the maze is exited, it will add 1 to the attempts
	Global.attempts += 1
	get_tree().call_deferred("reload_current_scene")
	
