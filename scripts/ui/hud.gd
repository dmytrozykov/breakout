class_name Hud
extends Control

enum PopupStyle { NONE, GAME_OVER, WIN }

signal popup_button_pressed
signal popup_main_menu_button_pressed

const POPUP_LABEL_TEXT: Dictionary[PopupStyle, String] = {
	PopupStyle.GAME_OVER: "Game over",
	PopupStyle.WIN: "You won!",
}

const POPUP_BUTTON_TEXT: Dictionary[PopupStyle, String] = {
	PopupStyle.GAME_OVER: "Retry",
	PopupStyle.WIN: "Play again",
}

@onready var _score_label: Label = %ScoreLabel
@onready var _lives_label: Label = %LivesLabel
@onready var _popup: Control = %Popup
@onready var _popup_label: Label = %PopupLabel
@onready var _popup_button: Button = %PopupButton
@onready var _popup_main_menu_button: Button = %PopupMainMenuButton

var _popup_style := PopupStyle.NONE

func set_score(value: int) -> void:
	_score_label.text = "%03d" % value

func set_lives(value: int) -> void:
	_lives_label.text = "%d" % value

func set_popup_style(style: PopupStyle) -> void:
	_popup_style = style
	_popup_label.text = POPUP_LABEL_TEXT[style]
	_popup_button.text = POPUP_BUTTON_TEXT[style]

func clear_popup_style() -> void:
	_popup_style = PopupStyle.NONE

func show_popup() -> void:
	if _popup_style == PopupStyle.NONE:
		return
	_popup.show()

func hide_popup() -> void:
	_popup.hide()

func _ready() -> void:
	hide_popup()
	_popup_button.pressed.connect(popup_button_pressed.emit)
	_popup_main_menu_button.pressed.connect(popup_main_menu_button_pressed.emit)
