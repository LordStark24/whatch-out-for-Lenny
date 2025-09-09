extends Node

@export var mob_scene: PackedScene
@export var lenny_scene: PackedScene

var score
var max_mob = 150
var max_lenny = 75
var mob_count = 0
var lenny_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalManager.on_bullet_hit.connect(on_bullet_hit)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$LennyTimer.stop()
	$IncrementTimer.stop()
	$HUD.show_game_over()

func new_game():
	score = 0
	get_tree().call_group("mobs", "queue_free")
	get_tree().call_group("lenny", "queue_free")
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	$IncrementTimer.start()  # Start the timer that increments mob and lenny counts

# Called every 30 seconds to increase mob_count and lenny_count
func _on_increment_timer_timeout() -> void:
	mob_count += 10
	lenny_count += 2
	print("Mob count increased to: ", mob_count)
	print("Lenny count increased to: ", lenny_count)

func _on_mob_timer_timeout() -> void:
	var mob = mob_scene.instantiate()
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	var direction = mob_spawn_location.rotation + PI / 2
	mob.position = mob_spawn_location.position
	direction += randf_range(-PI / 4, PI / 4)

	# Rotate the mob for movement direction
	mob.rotation = direction
	
	# Get the AnimatedSprite2D and counter its rotation
	if mob.has_node("AnimatedSprite2D"):
		var sprite = mob.get_node("AnimatedSprite2D")
		sprite.rotation = -mob.rotation  # This counter-rotates the sprite so it stays fixed

	# Set mob's velocity based on direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

	# Add mob to the scene if under the max limit
	if mob_count < max_mob:
		add_child(mob)
		mob_count += 1
	#var mob = mob_scene.instantiate()
	#var mob_spawn_location = $MobPath/MobSpawnLocation
	#mob_spawn_location.progress_ratio = randf()
	#var direction = mob_spawn_location.rotation + PI / 2
	#mob.position = mob_spawn_location.position
	#direction += randf_range(-PI / 4, PI / 4)
	#mob.rotation = direction
	#var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	#mob.linear_velocity = velocity.rotated(direction)
	#if mob_count < max_mob:
		#add_child(mob)
		#mob_count += 1

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
	$LennyTimer.start()
	$IncrementTimer.start()  # Ensure the increment timer starts when the game starts

func _on_lenny_timer_timeout() -> void:
	var lenny = lenny_scene.instantiate()
	var lenny_spawn_location = $MobPath/MobSpawnLocation
	lenny_spawn_location.progress_ratio = randf()
	var direction = lenny_spawn_location.rotation + PI / 2
	lenny.position = lenny_spawn_location.position
	direction += randf_range(-PI / 4, PI / 4)

	# Rotate the mob for movement direction
	lenny.rotation = direction
	
	# Get the AnimatedSprite2D and counter its rotation
	if lenny.has_node("AnimatedSprite2D"):
		var sprite = lenny.get_node("AnimatedSprite2D")
		sprite.rotation = -lenny.rotation  # This counter-rotates the sprite so it stays fixed

	# Set mob's velocity based on direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	lenny.linear_velocity = velocity.rotated(direction)

	# Add mob to the scene if under the max limit
	if mob_count < max_mob:
		add_child(lenny)
		mob_count += 1
	#var lenny = lenny_scene.instantiate()
	#var lenny_spawn_location = $MobPath/MobSpawnLocation
	#lenny_spawn_location.progress_ratio = randf()
	#var direction = lenny_spawn_location.rotation + PI / 2
	#lenny.position = lenny_spawn_location.position
	#direction += randf_range(-PI / 4, PI / 4)
	#lenny.rotation = direction
	#var velocity = Vector2(randf_range(300.0, 450.0), 0.0)
	#lenny.linear_velocity = velocity.rotated(direction)
	#if lenny_count < max_lenny:
		#add_child(lenny)
		#lenny_count += 1
	
func on_bullet_hit() -> void:
	$ScoreTimer.stop()
	$MobTimer.stop()
	$LennyTimer.stop()
	$IncrementTimer.stop()
	$Player.hide()
	$HUD.lenny_game_over()


#extends Node
#
#@export var mob_scene: PackedScene
#@export var lenny_scene: PackedScene
#
#var score
#var max_mob = 0
#var max_lenny = 0
#var mob_count = 0
#var lenny_count = 0
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#SignalManager.on_bullet_hit.connect(on_bullet_hit)
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass
#
#func game_over():
	#$ScoreTimer.stop()
	#$MobTimer.stop()
	#$LennyTimer.stop()
	#$HUD.show_game_over()
#
#func new_game():
	#score = 0
	#mob_count = 10
	#lenny_count = 2
	#get_tree().call_group("mobs", "queue_free")
	#$Player.start($StartPosition.position)
	#$StartTimer.start()
	#$HUD.update_score(score)
	#$HUD.show_message("Get Ready")
#
#func _on_mob_timer_timeout() -> void:
	## Create a new instance of the Mob scene.
	#var mob = mob_scene.instantiate()
	## Choose a random location on Path2D.
	#var mob_spawn_location = $MobPath/MobSpawnLocation
	#mob_spawn_location.progress_ratio = randf()
	## Set the mob's direction perpendicular to the path direction.
	#var direction = mob_spawn_location.rotation + PI / 2
	## Set the mob's position to a random location.
	#mob.position = mob_spawn_location.position
	## Add some randomness to the direction.
	#direction += randf_range(-PI / 4, PI / 4)
	#mob.rotation = direction
	## Choose the velocity for the mob.
	#var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	#mob.linear_velocity = velocity.rotated(direction)
	## Spawn the mob by adding it to the Main scene.
	#if mob_count < max_mob:
		#add_child(mob)
		#mob_count += 1
#
#func _on_score_timer_timeout() -> void:
	#score += 1
	#$HUD.update_score(score)
#
#func _on_start_timer_timeout() -> void:
	#$MobTimer.start()
	#$ScoreTimer.start()
	#$LennyTimer.start()
#
#func _on_lenny_timer_timeout() -> void:
	## Create a new instance of the Mob scene.
	#var lenny = lenny_scene.instantiate()
	## Choose a random location on Path2D.
	#var lenny_spawn_location = $MobPath/MobSpawnLocation
	#lenny_spawn_location.progress_ratio = randf()
	## Set the mob's direction perpendicular to the path direction.
	#var direction = lenny_spawn_location.rotation + PI / 2
	## Set the mob's position to a random location.
	#lenny.position = lenny_spawn_location.position
	## Add some randomness to the direction.
	#direction += randf_range(-PI / 4, PI / 4)
	#lenny.rotation = direction
	## Choose the velocity for the mob.
	#var velocity = Vector2(randf_range(300.0, 450.0), 0.0)
	#lenny.linear_velocity = velocity.rotated(direction)
	## Spawn the mob by adding it to the Main scene.
	#if lenny_count < max_lenny:
		#add_child(lenny)
		#lenny_count += 1
	#
#func on_bullet_hit() -> void:
	#$ScoreTimer.stop()
	#$MobTimer.stop()
	#$LennyTimer.stop()
	#$Player.hide()
	#$HUD.lenny_game_over()
	#
