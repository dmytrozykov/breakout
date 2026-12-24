class_name SettingsMenu
extends CanvasLayer

@onready var _difficulty_option_button: OptionButton = %DifficultyOptionButton

func _ready() -> void:
	for i in Settings.difficulties.size():
		var difficulty := Settings.difficulties[i]
		_difficulty_option_button.add_item(difficulty.name, i)
	
	_difficulty_option_button.selected = Settings.get_difficulty_id()

func _on_save_button_pressed() -> void:
	Settings.set_difficulty_id(_difficulty_option_button.selected)
	Settings.save()
	get_tree().change_scene_to_packed(SceneRegistry.main_menu_scene)
