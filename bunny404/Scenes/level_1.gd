extends Node2D

var item_count := 0
var target_items := 10
var lives := 3
var player_start_position: Vector2

@export var full_heart: Texture2D
@export var empty_heart: Texture2D

@onready var items_label = %ItemsLabel
@onready var heart1 = %Heart1
@onready var heart2 = %Heart2
@onready var heart3 = %Heart3
@onready var player = $Player


func _ready():
	player_start_position = player.global_position
	update_ui()


func update_ui():
	items_label.text = str(item_count) + " / " + str(target_items)

	heart1.texture = full_heart if lives >= 1 else empty_heart
	heart2.texture = full_heart if lives >= 2 else empty_heart
	heart3.texture = full_heart if lives >= 3 else empty_heart


func add_item():
	item_count += 1
	if item_count > target_items:
		item_count = target_items

	update_ui()


func damage_player():
	if player == null:
		return

	if not player.can_take_damage:
		return

	lives -= 1
	if lives < 0:
		lives = 0

	update_ui()

	player.start_hurt()
	player.global_position = player_start_position

	if lives <= 0:
		get_tree().change_scene_to_file("res://game_over.tscn")


func check_level_end():
	if item_count >= target_items:
		get_tree().change_scene_to_file("res://you_win.tscn")
	else:
		get_tree().change_scene_to_file("res://game_over.tscn")


func _on_level_end_body_entered(body):
	if body.name == "Player":
		check_level_end()
