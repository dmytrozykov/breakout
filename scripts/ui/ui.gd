class_name Ui
extends CanvasLayer

signal popup_button_pressed
signal main_menu_button_pressed

@onready var _hud: Hud = %HUD
@onready var _pause_menu: PauseMenu = %PauseMenu

func _on_main_lives_changed(lives: int) -> void:
	_hud.set_lives(lives)

func _on_main_score_changed(score: int) -> void:
	_hud.set_score(score)

func _on_main_state_changed(state: Main.GameState) -> void:
	match state:
		Main.GameState.PLAYING:
			_hud.clear_popup_style()
			_hud.hide_popup()
		Main.GameState.GAME_OVER:
			_hud.set_popup_style(Hud.PopupStyle.GAME_OVER)
			_hud.show_popup()
		Main.GameState.WIN:
			_hud.set_popup_style(Hud.PopupStyle.WIN)
			_hud.show_popup()

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_hud.popup_button_pressed.connect(popup_button_pressed.emit)
	_hud.popup_main_menu_button_pressed.connect(_on_main_menu_button_pressed)
	_pause_menu.main_menu_button_pressed.connect(_on_main_menu_button_pressed)
	_pause_menu.resume_button_pressed.connect(_on_resume_button_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = not get_tree().paused
		if get_tree().paused:
			_hud.hide_popup()
			_pause_menu.show()
		else:
			_hud.show_popup()
			_pause_menu.hide()

func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	_hud.show_popup()
	_pause_menu.hide()

func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	main_menu_button_pressed.emit()
