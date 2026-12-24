@tool
class_name Difficulty
extends Resource

@export var name := "Normal"
@export_range(1, 5) var start_lives := 3
@export_range(100, 400) var start_ball_speed := 150
@export_range(40, 100) var speed_increase := 60
@export var hit_count_triggers: Array[int] = [4, 12]
@export var tier_triggers: Array[BrickTier]:
    set(new_value):
        var result: Array[BrickTier] = []
        for tier in new_value:
            if tier == null or not result.has(tier):
                result.append(tier)
        tier_triggers = result
