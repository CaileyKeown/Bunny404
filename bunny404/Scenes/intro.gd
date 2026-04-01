extends Control

@export var slides: Array[Texture2D] = []
@export var slide_time := 2.0

var current_slide := 0

@onready var image = $TextureRect
@onready var start_button = $StartButton


func _ready():
	start_button.hide()

	if slides.size() > 0:
		image.texture = slides[0]

	if slides.size() > 1:
		play_intro()


func play_intro() -> void:
	while current_slide < slides.size() - 1:
		await get_tree().create_timer(slide_time).timeout
		current_slide += 1
		image.texture = slides[current_slide]

	start_button.show()


func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
