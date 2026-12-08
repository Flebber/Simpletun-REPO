extends Node
class_name EntityMovement

@export var path : Path2D
@export var path_follow : PathFollow2D
@export var detect_range: Area2D


var is_moving : bool
var is_attacking : bool
var in_range : bool

var parent : Area2D
var player : Player

func setup():
	parent = get_parent()
	detect_range.body_entered.connect(range_detected)
	detect_range.body_exited.connect(range_unable)


func _process(delta: float) -> void:
	detect_range.position = parent.position
	
func range_detected(body):
	if body is Player:
		print(body, " in range")

func range_unable(body):
	if body is Player:
		print(body, " is out of range")
