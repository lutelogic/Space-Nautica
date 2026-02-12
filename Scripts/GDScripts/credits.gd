extends Control

func _ready():
	# Connect to the window resize signal so it updates instantly
	get_viewport().size_changed.connect(_auto_scale_background)
	_auto_scale_background() # run once at launch
	
func _auto_scale_background():
	var screen = get_viewport_rect().size
	
	# 1. Force teh background textures to match teh New screen size
	$ParallaxBackground/parallexFarStars/menuBackground.set_deferred("size", screen)
	$ParallaxBackground/parallexNearStars/starBackground2.set_deferred("size", screen)
		
	# 2. Update mirroring so the loop maintains its view
	$ParallaxBackground/parallexFarStars.motion_mirroring = screen
	$ParallaxBackground/parallexNearStars.motion_mirroring = screen
	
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
	
	
