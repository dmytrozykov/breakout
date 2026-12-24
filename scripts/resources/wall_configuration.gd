class_name WallConfiguration
extends Resource

@export var bricks_per_row := 14
@export var brick_margin := 2
@export_custom(PROPERTY_HINT_DICTIONARY_TYPE, "24/17:BrickTier;2/1:1,10,suffix:rows")
var layout: Dictionary[BrickTier, int] = {}
