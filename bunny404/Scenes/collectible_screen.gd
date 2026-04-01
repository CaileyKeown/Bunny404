extends Area2D

@export var block_texture: Texture2D
@export var used_texture: Texture2D
@export var collectible_scene: PackedScene

var used := false

@onready var sprite = $Sprite2D


func _ready():
	if block_texture != null:
		sprite.texture = block_texture


func activate_block():
	if used:
		return

	used = true

	if used_texture != null:
		sprite.texture = used_texture

	if collectible_scene != null:
		var collectible = collectible_scene.instantiate()
		get_parent().add_child(collectible)
		collectible.global_position = global_position + Vector2(0, -32)
