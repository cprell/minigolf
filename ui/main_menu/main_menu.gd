extends Control

@export var level_1: Button
@export var level_2: Button
@export var settings: Button
@export var exit_game: Button
@export var start_game: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	level_1.pressed.connect(_on_level_1_pressed)
	settings.pressed.connect(_on_settings_pressed)
	if not OS.has_feature("web"):
		exit_game.pressed.connect(_on_exit_game_pressed)
	else:
		exit_game.hide()

	level_1.grab_focus_silent()


func _on_level_1_pressed():
	get_tree().change_scene_to_packed(start_game)


func _on_settings_pressed():
	get_tree().change_scene_to_file("res://ui/main_menu/settings.tscn")


func _on_exit_game_pressed():
	get_tree().quit()
