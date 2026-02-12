extends Control

#var ufo_active = false
#var ufo_direction = 1 # 1 will bring the ufo in left to right, -1 will bring the ufo right to left
#var ufo_speed = 150.0
#var ufo_freq = 0.005
#var ufo_amp = 150.0   Moved to c# script

func _ready():
	# Connect to the window resize signal so it updates instantly
	get_viewport().size_changed.connect(_auto_scale_background)
	_auto_scale_background() # run once at launch
	#$UFOSprite.hide() # This will start the ufo invisible
	#_start_ufo_timer() moved to c# script
	
#func _start_ufo_timer():
	## Random wait time between 5 and 15 seconds
	#$Timer.wait_time = randf_range(5.0, 15.0)
	#$Timer.start()
	#
#func _on_timer_timeout():
	#var screen = get_viewport_rect().size
	#ufo_active = true
	#
	## 50/50 chance to come from left or right
	#if randf() > 0.5:
		#ufo_direction = 1
		#$UFOSprite.position.x = -100 # start off left
		#$UFOSprite.flip_h = false
	#else:
		#ufo_direction = -1
		#$UFOSprite.position.x = screen.x + 100 # start off right
		#$UFOSprite.flip_h = true
	##Randomize starting height between 20% and 80% of the screen
	#$UFOSprite.position.y = randf_range(screen.y * 0.2, screen.y * 0.8)
	#
	#$UFOSprite.show()
	

func _auto_scale_background():
	var screen = get_viewport_rect().size
	
	# 1. Force teh background textures to match teh New screen size
	$ParallaxBackground/parallexFarStars/menuBackground.set_deferred("size", screen)
	$ParallaxBackground/parallexNearStars/starBackground2.set_deferred("size", screen)
		
	# 2. Update mirroring so the loop maintains its view
	$ParallaxBackground/parallexFarStars.motion_mirroring = screen
	$ParallaxBackground/parallexNearStars.motion_mirroring = screen
	
# Called when the node enters the scene tree for the first time.
func _on_maze_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/my_level.tscn")

func _on_maze_button_mouse_entered():
	$VBoxContainer/mazeButton.modulate = Color("#ff00ff") # Neon Magneta glow pulse for button hovering
	
func _on_maze_button_mouse_exited():
	$VBoxContainer/mazeButton.modulate = Color(1,1,1) # returns to normal
	
func _on_shooter_button_mouse_entered():
	$VBoxContainer/shooterButton.modulate = Color("#ff00ff") # Neon Magneta glow pulse for button hovering
	
func _on_shooter_button_mouse_exited():
	$VBoxContainer/shooterButton.modulate = Color(1,1,1) # returns to normal

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_shooter_button_pressed():
	pass

func _process(delta):
	#This will make the title bob
	# Time.get_ticks_msec() gives us a constantly increasing number
	var screen = get_viewport_rect().size
	var bobbing = sin(Time.get_ticks_msec() * 0.002) * 10
	var pulse = 1.0 + (sin(Time.get_ticks_msec() * 0.005) * 0.05)

	# HEIGHT: Adjusts how the height sits to give the bobbing affect
	$titleLabel.global_position.y = (screen.y / 2 * 0.55) + bobbing 
	$titleLabel.scale= Vector2(pulse, pulse)
	
	#to create the image of moving through space, we will need this code to 
	#move the background and reset the position
	$ParallaxBackground.scroll_offset.x -= 100 * delta
	
	#if ufo_active:
		#var time = Time.get_ticks_msec()
		#
		## Move based on direction
		#$UFOSprite.position.x += (ufo_speed * ufo_direction) * delta
		## Bobbing logic (sin wave)
		#var base_height = screen.y * 0.5
		#var wave = sin(time * ufo_freq) * ufo_amp
		#$UFOSprite.position.y = base_height + wave
		#
		## Check if it has finished crossing
		#if (ufo_direction == 1 and $UFOSprite.position.x > screen.x + 200) or \
		   #(ufo_direction == -1 and $UFOSprite.position.x < -200):
			#ufo_active = false
			#$UFOSprite.hide()
			#_start_ufo_timer()
	#
