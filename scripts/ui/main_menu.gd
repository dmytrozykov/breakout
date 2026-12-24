class_name MainMenu
extends CanvasLayer

@onready var _version_label: Label = %VersionLabel

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(SceneRegistry.main_scene)

func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_packed(SceneRegistry.settings_menu_scene)

func _on_exit_button_pressed() -> void:
	get_tree().quit()

func _ready() -> void:
	_version_label.text = ProjectSettings.get_setting("application/config/version", "")
