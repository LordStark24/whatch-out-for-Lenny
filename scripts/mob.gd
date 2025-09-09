#extends RigidBody2D
#
#@onready var hit_particles = preload("res://scenes/explode.tscn")
#
#func _ready():
	## Select a random animation from the available mob types
	#var mob_types = $AnimatedSprite2D.sprite_frames.get_animation_names()
	#$AnimatedSprite2D.play(mob_types[randi() % mob_types.size()])
#
#func _process(delta: float) -> void:
	#pass
#
#func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	#queue_free()
#
## Function to instantiate and modify particle effect based on current animation
#func mob_hit_particles():
	## Instantiate the particles
	#var particle = hit_particles.instantiate()
	#particle.position = global_position
	#particle.rotation = global_rotation
	#
	## Get the current animation of the mob
	#var current_animation = $AnimatedSprite2D.animation
	#
	## Change the color ramp (gradient) of the particle based on the animation
	#var gradient = Gradient.new()
	#match current_animation:
		#"walk":
			#set_gradient_color(gradient, Color(1, 0.5, 0, 1), Color(1, 0, 0, 1))  # Fire: orange to red
		#"jump":
			#set_gradient_color(gradient, Color(0.5, 0.5, 1, 1), Color(0, 1, 1, 1))  # Ice: light blue to cyan
		#"swim":
			#set_gradient_color(gradient, Color(0.3, 0.8, 0.3, 1), Color(0.1, 0.4, 0.1, 1))  # Poison: green
		#_:
			#set_gradient_color(gradient, Color (1, 1, 1, 1), Color(1, 1, 1, 1))  # Default to white
	#
	## Apply the gradient to the particle system's ColorRamp
	#particle.color_ramp = gradient
	#
	## Start emitting particles
	#particle.emitting = true
	#
	## Add the particle to the scene
	#get_tree().current_scene.add_child(particle)
	#
	## Free the mob after the effect plays
	#queue_free()
#
## Helper function to set the gradient colors
#func set_gradient_color(gradient: Gradient, start_color: Color, end_color: Color) -> void:
	#gradient.set_color_at_offset(0.0, start_color)  # Start of the particle's life
	#gradient.set_color_at_offset(1.0, end_color)    # End of the particle's life


extends RigidBody2D

@onready var hit_particles = preload("res://scenes/explode.tscn")


func _ready():
	var mob_types = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.play(mob_types[randi() % mob_types.size()])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
	
func mob_hit_particles():
	var particle = hit_particles.instantiate()
	particle.position = global_position
	particle.rotation = global_rotation
	particle.emitting = true
	get_tree().current_scene.add_child(particle)
	
	queue_free()
