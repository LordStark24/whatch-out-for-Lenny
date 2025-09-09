extends Area2D

signal lenny_hit

const SCATTER_BULB_OBJECT = preload("res://scenes/scatter_bulb_object.tscn")

var speed = 750

#func _ready() -> void:
	#hide()

func _physics_process(delta):
	position += transform.x * speed * delta
	$AnimatedSprite2D.play()
	
func _process(delta: float) -> void:
	pass

func _on_Bullet_body_entered(body):
	if body.is_in_group("mobs"):
		body.mob_hit_particles()
		drop_bulb()

		body.queue_free()
	elif body.is_in_group("lenny"):
		SignalManager.on_bullet_hit.emit()
		body.queue_free()
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func drop_bulb():
	var bulb_instance = SCATTER_BULB_OBJECT.instantiate()
	bulb_instance.position = global_position
	get_tree().root.get_node("Main").add_child(bulb_instance)
