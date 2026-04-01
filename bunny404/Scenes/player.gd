extends CharacterBody2D

@export var walk_speed = 150.0
@export var run_speed = 250.0
@export var jump_velocity = -630.0
@export var bounce_velocity = -350.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var can_take_damage := true

@onready var animated_sprite = $AnimatedSprite2D


func _physics_process(delta):
	
	if not is_on_floor():
		velocity.y += gravity * delta

	
	if can_take_damage:
		
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

		
		var direction = Input.get_axis("move_left", "move_right")

		var current_speed = walk_speed
		if Input.is_action_pressed("run"):
			current_speed = run_speed

		if direction != 0:
			velocity.x = direction * current_speed
		else:
			velocity.x = 0

		
		if direction < 0:
			animated_sprite.flip_h = true
		elif direction > 0:
			animated_sprite.flip_h = false

		
		if not is_on_floor():
			animated_sprite.play("jump")
		elif direction != 0:
			if Input.is_action_pressed("run"):
				animated_sprite.play("run")
			else:
				animated_sprite.play("walk")
		else:
			animated_sprite.play("idle")
	else:
		
		velocity.x = 0

	move_and_slide()


func bounce():
	velocity.y = bounce_velocity


func start_hurt():
	if not can_take_damage:
		return

	can_take_damage = false
	velocity = Vector2(0, -200) 

	animated_sprite.play("hurt")

	await get_tree().create_timer(0.6).timeout

	can_take_damage = true


func _on_head_hitbox_body_entered(body):
	if velocity.y < 0 and body.has_method("activate_block"):
		body.activate_block()
