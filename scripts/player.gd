extends Area2D

signal hit

@onready var scatter_bulb_timer: Timer = $ScatterBulbTimer
@onready var fire_position: Marker2D = $AnimatedSprite2D/FirePosition
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var speed = 400
@export var bullet_speed = 2000

const BULLET = preload("res://scenes/bullet.tscn")
const SCATTER_BULB = preload("res://scenes/scatter_bulb.tscn")

var screen_size
var is_scatter_bulb_active = false

func _ready() -> void:
	screen_size = get_viewport_rect().size
	SignalManager.scatter_bulb_pickedup.connect(_on_scatter_bulb_pickup)
	SignalManager.scatter_bulb_time_end.connect(_on_scatter_bulb_end)
	hide()

func _process(delta: float) -> void:
	var velocity = Vector2.ZERO  # The player's movement vector.

	# Left stick movement (or keyboard movement)
	velocity.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	velocity.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	
	# Normalize velocity to avoid faster diagonal movement
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()

		# Flip the sprite horizontally based on left/right movement
		if velocity.x < 0:
			$AnimatedSprite2D.flip_h = false #scale.x = abs($AnimatedSprite2D.scale.x)  # Flip sprite horizontally
		elif velocity.x > 0:
			$AnimatedSprite2D.flip_h = true #scale.x = -abs($AnimatedSprite2D.scale.x)   # Reset sprite to default orientation

	else:
		$AnimatedSprite2D.stop()

	# Apply movement
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	# Controller right stick aiming
	var right_stick_x = Input.get_action_strength("right_stick_right") - Input.get_action_strength("right_stick_left")
	var right_stick_y = Input.get_action_strength("right_stick_down") - Input.get_action_strength("right_stick_up")

	# Aiming logic
	if right_stick_x != 0 or right_stick_y != 0:
		# Aim using the right stick
		var right_stick_direction = Vector2(right_stick_x, right_stick_y)
		$AnimatedSprite2D/FirePosition.rotation = right_stick_direction.angle()
		
	elif velocity.length() > 0:
		# Aim using movement direction if right stick is not used
		$AnimatedSprite2D/FirePosition.rotation = velocity.angle()

	# Shooting action
	if Input.is_action_just_pressed("shoot"):
		shoot()

# Called when the player is hit
func _on_body_entered(body: Node2D) -> void:
	hide()  # Player disappears after being hit
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

# Start the player at a specific position
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

# Shooting functionality
func shoot():
	if is_scatter_bulb_active:
		var scatter_bulb_instance = SCATTER_BULB.instantiate()
		scatter_bulb_instance.position = $AnimatedSprite2D/FirePosition.get_global_position()
		#scatter_bulb_instance.BULLET = BULLET
		get_tree().root.get_node("Main").add_child(scatter_bulb_instance)
	else:
		var bullet_instance = BULLET.instantiate()
		bullet_instance.position = $AnimatedSprite2D/FirePosition.get_global_position()
		bullet_instance.rotation_degrees = $AnimatedSprite2D/FirePosition.rotation_degrees  # Ensure bullet follows FirePosition's rotation
		get_tree().root.get_node("Main").add_child(bullet_instance)
		
	if animated_sprite_2d.flip_h:
		fire_position.position.x = 40

func activate_spatter_shot():
	is_scatter_bulb_active = true
	scatter_bulb_timer.start()
	

func _on_scatter_bulb_pickup():
	is_scatter_bulb_active = true
	
func _on_scatter_bulb_timer_timeout() -> void:
	SignalManager.scatter_bulb_time_end.emit()

func _on_scatter_bulb_end():
	is_scatter_bulb_active = false
