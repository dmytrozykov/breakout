class_name PauseMenu
extends Control

signal resume_button_pressed
signal main_menu_button_pressed

func _ready() -> void:
	hide()

func _on_resume_button_pressed() -> void:
	resume_button_pressed.emit()

func _on_main_menu_button_pressed() -> void:
	main_menu_button_pressed.emit()
