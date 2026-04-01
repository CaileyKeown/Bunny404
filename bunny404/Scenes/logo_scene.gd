extends Control

@export var wait_time := 2.0

func _ready():
	print("logo scene started")
	await get_tree().create_timer(wait_time).timeout
	print("going to level 1")
	get_tree().change_scene_to_file("res://level_1.tscn")
