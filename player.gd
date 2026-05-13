extends CharacterBody2D

@export var projectile_scene: PackedScene

@export var speed = 400.0
enum State {IDLE, WALK}
var current_state = State.IDLE
var can_shoot = true

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	var shoot_direction = Input.get_vector("shoot_left", "shoot_right","shoot_up","shoot_down")
	
	if shoot_direction != Vector2.ZERO:
		shoot(shoot_direction)
	
	match current_state:
		State.IDLE:
			velocity = Vector2.ZERO
			if direction != Vector2.ZERO:
				current_state = State.WALK

		State.WALK:
			velocity = direction * speed
			if direction == Vector2.ZERO:
				current_state = State.IDLE

	move_and_slide()
	update_animations(direction)

func shoot(direction: Vector2):
	if not can_shoot: return
	can_shoot = false
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	
	projectile.global_position = global_position + (direction * 50)
	projectile.setup(direction)
	
	await get_tree().create_timer(0.2).timeout
	can_shoot = true
	

func update_animations(direction):
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true

	match current_state:
		State.IDLE:
			sprite.play("idle")
		State.WALK:
			sprite.play("walk")

func _on_animated_sprite_2d_animation_finished():
		current_state = State.IDLE
