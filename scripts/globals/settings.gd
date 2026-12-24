extends Node

const PATH := "user://settings.cfg"

@export var difficulties: Array[Difficulty]

var _difficulty_id := 1;

func save() -> void:
	var config := ConfigFile.new()
	config.set_value("gameplay", "_difficulty_id", _difficulty_id)
	config.save(PATH)

func get_difficulty() -> Difficulty:
	return difficulties[_difficulty_id]

func set_difficulty_id(id: int) -> void:
	_difficulty_id = id

func get_difficulty_id() -> int:
	return _difficulty_id

func _ready() -> void:
	_load()

func _load() -> void:
	var config := ConfigFile.new()
	if config.load(PATH) != OK:
		return
	_difficulty_id = config.get_value("gameplay", "_difficulty_id", 1)
