extends Control


@export var back: Button
@export var speed_slider: HSlider

func _ready() -> void:
	LoadAndSaveSettings.load_settings()
	speed_slider.value = LoadAndSaveSettings.example_setting
	back.pressed.connect(_on_back_pressed)
	speed_slider.value_changed.connect(_on_value_changed)
	back.grab_focus_silent()


func _on_value_changed(value: float):
	var example_setting = int(value)
	LoadAndSaveSettings.example_setting = example_setting
	LoadAndSaveSettings.save_settings()

func _on_back_pressed():
	get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
