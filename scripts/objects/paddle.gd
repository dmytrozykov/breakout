class_name Paddle
extends CharacterBody2D

const HALF_WIDTH := 30

@export_range(100, 1000, 10) var speed := 400

@onready var _initial_position := position

var _can_move := false

func reset() -> void:
	position = _initial_position
	_can_move = false

func set_can_move(value: bool) -> void:
	_can_move = value

func _physics_process(delta: float) -> void:
	if not _can_move:
		return
	
	var step := speed * delta
	var target_x := position.x + Input.get_axis("left", "right") * step
	var max_x = get_viewport_rect().size.x - HALF_WIDTH
	position.x = clampf(move_toward(position.x, target_x, step), HALF_WIDTH, max_x)
