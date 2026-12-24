class_name Ball
extends CharacterBody2D

const MAX_BOUNCE_ANGLE := deg_to_rad(60.0)

var _can_move := false

signal brick_hit(brick: Brick)

func reset_position() -> void:
	position = get_viewport_rect().size / 2.0

func reset() -> void:
	reset_position()
	velocity = Vector2.ZERO	
	_can_move = false

func launch(speed: float) -> void:
	velocity = Vector2.DOWN * speed

func increase_speed(delta: float) -> void:
	var direction := velocity.normalized()
	var speed := velocity.length() + delta
	velocity = direction * speed

func set_can_move(value: bool) -> void:
	_can_move = value

func _physics_process(delta: float) -> void:
	if not _can_move:
		return

	var collision := move_and_collide(velocity * delta)
	if collision == null:
		return
	
	var collider := collision.get_collider()
	if collider as Paddle != null:
		Sfx.paddle_hit.play()
		_bounce_off_paddle(collider as Paddle)
	else:
		if collider as Brick != null:
			var brick := collider as Brick
			brick_hit.emit(brick)
			brick.destroy()
			Sfx.brick_hit.play()
		else:
			Sfx.wall_hit.play()

		velocity = velocity.bounce(collision.get_normal())

func _bounce_off_paddle(paddle: Paddle) -> void:
	var offset := clampf((position.x - paddle.position.x) / Paddle.HALF_WIDTH, -1.0, 1.0)
	var angle := offset * MAX_BOUNCE_ANGLE
	velocity = Vector2(sin(angle), -cos(angle)) * velocity.length()
