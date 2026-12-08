extends Node
class_name EntityMovement

@export var path : Path2D
@export var path_follow : PathFollow2D
@export var detect_range: Area2D
@export var range_collision_check: CollisionCheck

var is_moving : bool
var is_attacking : bool
var in_range : bool

var parent : Area2D
var player : Player

func setup():
	parent = get_parent()
	range_collision_check.collided.connect(range_detected)

func _process(delta: float) -> void:
	detect_range.position = parent.position
	
func range_detected(body):
	print(body, " in range")
