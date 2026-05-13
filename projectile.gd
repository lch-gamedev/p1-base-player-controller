extends Area2D

@export var speed: float = 1100.0
var direction: Vector2 = Vector2.ZERO

func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	
func setup(dir: Vector2):
	direction = dir.normalized()
	rotation = direction.angle()
	
	if abs(rotation) > PI / 2:
		$"%Sprite2D".flip_v = true
	else:
		$"%Sprite2D".flip_v = false
	
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
