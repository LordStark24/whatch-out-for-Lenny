extends Node2D

const BULLET = preload("res://scenes/bullet.tscn")
@export var bullet_speed: float = 300.0
@export var number_of_shots: int = 64 # Total bullets in the spatter shot

func _ready():
	# Spawn bullets in a circular pattern
	for i in range(number_of_shots):
		# Calculate the angle for this bullet
		var angle = i * TAU / number_of_shots # TAU is 2 * PI
		
		# Instance the bullet
		var bullet = BULLET.instantiate()
		
		# Set bullet's position and direction
		bullet.global_position = global_position
		bullet.rotation = angle
		
		# Set bullet's velocity (if using Rigidbody2D or custom movement logic)
		if bullet.has_method("set_velocity"):
			var velocity = Vector2(cos(angle), sin(angle)) * bullet_speed
			bullet.set_velocity(velocity)
		
		# Add bullet to the scene tree
		get_parent().add_child(bullet)
	
	# Optionally, queue free the spatter shot itself
	queue_free()
