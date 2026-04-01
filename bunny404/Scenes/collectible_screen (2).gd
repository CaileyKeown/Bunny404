
extends StaticBody2D

@export var collectible_scene: PackedScene

var used := false


func activate_block():
	if used:
		return

	used = true

	if collectible_scene != null:
		var collectible = collectible_scene.instantiate()
		get_parent().add_child(collectible)
		collectible.global_position = global_position + Vector2(0, -40)
