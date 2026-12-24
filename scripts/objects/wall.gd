class_name Wall
extends Node2D

@export var brick_scene: PackedScene
@export var configuration: WallConfiguration

var brick_count := 0

func build() -> void:
	_clear()
	var y := 0
	for tier in configuration.layout:
		var row_count := configuration.layout[tier]
		brick_count += row_count * configuration.bricks_per_row
		for i in row_count:
			for x in configuration.bricks_per_row:
				var brick = brick_scene.instantiate() as Brick
				brick.tier = tier
				var position_x := x * (Brick.WIDTH + (configuration.brick_margin * 2))
				var position_y := y * (Brick.HEIGHT + (configuration.brick_margin * 2))
				brick.position = Vector2(position_x, position_y)
				add_child(brick)
			y += 1

func _clear() -> void:
	brick_count = 0
	for child in get_children():
		child.queue_free()
