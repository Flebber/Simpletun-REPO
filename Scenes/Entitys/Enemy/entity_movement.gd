extends Node
class_name EntityMovement

@export var owner_entity : CharacterBody2D
@export var path : Path2D
@export var path_follow : PathFollow2D
@export var detect_range: Area2D

@export var speed : float
@export var gravity : float
@export var tester: Sprite2D


var homePos : Vector2

var is_moving : bool
var is_attacking : bool
var in_range : bool

var parent : CharacterBody2D
var player : Player

var xdir : int
var velocity : Vector2

func setup():
	parent = get_parent()
	detect_range.body_entered.connect(range_detected)
	detect_range.body_exited.connect(range_unable)
	
	homePos = parent.position
	print(homePos)
	
func _physics_process(delta: float) -> void:
	detect_range.position = parent.position
	# Apply gravity
	if not parent.is_on_floor():
		parent.velocity.y += gravity * delta

	# Follow player
	if in_range:
		find_xdir(GameManager.playerScene.global_position)
		parent.velocity.x = xdir * speed
	else:
		parent.velocity.x = 0

	parent.move_and_slide()


func range_detected(body):
	if body is Player:
		in_range = true

func range_unable(body):
	if body is Player:
		in_range = false

func find_xdir(point : Vector2):
	if point.x > owner_entity.position.x:
		xdir = +1
	if point.x < owner_entity.position.x:
		xdir = -1
