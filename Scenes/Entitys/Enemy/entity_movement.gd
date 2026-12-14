extends Node
class_name EntityMovement

@export var owner_entity : CharacterBody2D
@export var path : Path2D
@export var path_follow : PathFollow2D
@export var detect_range: Area2D

@export var speed : float
@export var gravity : float
@export var tester: Sprite2D
#tween.tween_property(owner_entity, "position", path_follow.position, 4)

var homePos : Vector2

var is_moving : bool
var is_attacking : bool
var in_range : bool

var parent : CharacterBody2D
var player : Player

var xdir : int

func setup():
	parent = get_parent()
	detect_range.body_entered.connect(range_detected)
	detect_range.body_exited.connect(range_unable)
	
	homePos = parent.position
	print(homePos)

func _process(delta: float) -> void:
	detect_range.position = parent.position
	
	if in_range == true:
		path.curve.set_point_position(1, GameManager.playerScene.position)
		path_follow.progress_ratio = 1
		#owner_entity.position = path_follow.position
		find_xdir(GameManager.playerScene.position)
		var tween = create_tween()
		tween.tween_property(owner_entity, "position", path_follow.position, 4)
		print(path.curve.get_point_position(1))
	
	# Horizontal Movement
	#parent.velocity.x = xdir * speed 
	parent.move_and_slide()
	
	# Apply Gravity
	if not parent.is_on_floor():
		parent.velocity.y += gravity * delta

func range_detected(body):
	if body is Player:
		in_range = true
		path.curve.add_point(GameManager.playerScene.position)

func range_unable(body):
	if body is Player:
		in_range = false
		path.curve.set_point_position(1, homePos)

func find_xdir(point : Vector2):
	if point.x > owner_entity.position.x:
		xdir = +1
	if point.x < owner_entity.position.x:
		xdir = -1
