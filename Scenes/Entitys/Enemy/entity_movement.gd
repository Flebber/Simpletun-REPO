extends Node
class_name EntityMovement

@export var path : Path2D
@export var path_follow : PathFollow2D
@export var detect_range: StaticBody2D

var is_moving : bool
var is_attacking : bool
var in_range : bool

var parent : Area2D
var player : Player

func setup():
	parent = get_parent()

func _process(delta: float) -> void:
	print(detect_range.position)
	
