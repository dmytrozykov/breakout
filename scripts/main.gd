class_name Main
extends Node2D

enum GameState { PLAYING, GAME_OVER, WIN }

const RESET_TIMEOUT := 1.0

@onready var _ball: Ball = %Ball
@onready var _difficulty := Settings.get_difficulty()
@onready var _paddle: Paddle = %Paddle
@onready var _ui: Ui = %UI
@onready var _wall: Wall = %Wall

signal score_changed(score: int)
signal lives_changed(lives: int)
signal state_changed(state: GameState)

var _state := GameState.PLAYING
var _score := 0:
	set(new_value):
		_score = new_value
		score_changed.emit(_score)
var _lives: int:
	set(new_value):
		_lives = new_value
		lives_changed.emit(_lives)
var _hit_count := 0
var _tier_triggers: Array[BrickTier] = []

func _ready() -> void:
	_ui.popup_button_pressed.connect(_on_popup_button_pressed)
	_ui.main_menu_button_pressed.connect(_on_main_menu_button_pressed)
	_ball.brick_hit.connect(_on_ball_brick_hit)
	_change_state(GameState.PLAYING)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept") and _state != GameState.PLAYING:
		_change_state(GameState.PLAYING)

func _physics_process(_delta: float) -> void:
	match _state:
		GameState.PLAYING:
			if _ball.position.y > get_viewport_rect().size.y:
				_on_ball_lost()

func _change_state(new_state: GameState) -> void:
	_state = new_state
	state_changed.emit(_state)
	match _state:
		GameState.PLAYING:
			_reset()
			_start_ball_after_delay()
			_paddle.set_can_move(true)
			_ball.launch(_difficulty.start_ball_speed)
		
		GameState.GAME_OVER:
			Sfx.death.play()
			_stop()
		
		GameState.WIN:
			_stop()

func _reset() -> void:
	_wall.build()
	_paddle.reset()
	_ball.reset()
	_score = 0
	_hit_count = 0
	_tier_triggers = _difficulty.tier_triggers.duplicate()
	_lives = _difficulty.start_lives

func _stop() -> void:
	_paddle.set_can_move(false)
	_ball.set_can_move(false)

func _on_ball_lost() -> void:
	Sfx.ball_lost.play()
	_lives -= 1
	if _lives <= 0:
		_change_state(GameState.GAME_OVER)
		return
	_ball.set_can_move(false)
	_ball.reset_position()
	_start_ball_after_delay()

func _on_ball_brick_hit(brick: Brick) -> void:
	_score += brick.tier.score

	_wall.brick_count -= 1
	if _wall.brick_count == 0:
		_change_state(GameState.WIN)

	_hit_count += 1
	if _hit_count in _difficulty.hit_count_triggers:
		_ball.increase_speed(_difficulty.speed_increase)
	
	if brick.tier in _tier_triggers:
		_ball.increase_speed(_difficulty.speed_increase)
		_tier_triggers.erase(brick.tier)

func _on_popup_button_pressed() -> void:
	_change_state(GameState.PLAYING)

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_packed(SceneRegistry.main_menu_scene)

func _start_ball_after_delay() -> void:
	get_tree().create_timer(RESET_TIMEOUT, false) \
		.timeout.connect(_ball.set_can_move.bind(true))
