extends CharacterBody2D

@export var speed = 60.0
@export var move_distance = 100.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction = -1
var start_x = 0.0
var dead := false

@onready var animated_sprite = $AnimatedSprite2D


func _ready():
	start_x = global_position.x


func _physics_process(delta):
	if dead:
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	velocity.x = direction * speed

	if global_position.x < start_x - move_distance:
		direction = 1
	elif global_position.x > start_x + move_distance:
		direction = -1

	if direction < 0:
		animated_sprite.flip_h = true
	else:
		animated_sprite.flip_h = false

	if animated_sprite.animation != "walk":
		animated_sprite.play("walk")

	move_and_slide()


func _on_stomp_zone_body_entered(body):
	if dead:
		return

	if body.name == "Player" and body.velocity.y > 0:
		dead = true
		velocity = Vector2.ZERO
		body.bounce()
		die()


func _on_hurt_zone_body_entered(body):
	if dead:
		return

	if body.name == "Player":
		get_parent().damage_player()


func die():
	animated_sprite.play("hurt")
	await get_tree().create_timer(0.25).timeout
	queue_free()
