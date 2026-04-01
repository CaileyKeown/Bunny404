extends CharacterBody2D

@export var item_textures: Array[Texture2D] = []
@export var pop_velocity_y = -320.0
@export var side_velocity_x = 180.0
@export var pickup_delay = 0.35

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
@onready var pickup_area = $PickupArea


func _ready():
	if item_textures.size() > 0:
		sprite.texture = item_textures.pick_random()

	velocity.y = pop_velocity_y
	velocity.x = side_velocity_x

	
	pickup_area.monitoring = false
	await get_tree().create_timer(pickup_delay).timeout
	pickup_area.monitoring = true


func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		velocity.y = 0
		velocity.x = 0

	move_and_slide()


func _on_pickup_area_body_entered(body):
	if body.name == "Player":
		get_parent().add_item()
		queue_free()
