extends Node

const SETTINGS_PATH = "user://settings.cfg"

var example_setting: int = 0

func _ready() -> void:
	load_settings()


func load_settings():
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		return
	example_setting = config.get_value("example", "setting", 2)


func save_settings():
	var config := ConfigFile.new()
	config.set_value("example", "setting", example_setting)
	config.save(SETTINGS_PATH)
