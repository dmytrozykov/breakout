class_name Brick
extends StaticBody2D

const WIDTH := 30
const HEIGHT := 16

@onready var _color_rect: ColorRect = %ColorRect

var tier: BrickTier

func destroy() -> void:
	queue_free()

func _ready() -> void:
	_color_rect.color = tier.color
