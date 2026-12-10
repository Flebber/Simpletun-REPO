extends CharacterBody2D

@export var collision_check: CollisionCheck
@export var health: Health
@export var sprite_2d: Sprite2D
@export var entity_anims: EntityAnims
@export var attack_component: AttackComponent
@export var enemy_movement: EntityMovement
@export var area2d : Area2D

var is_dead : bool

func _ready() -> void:

	collision_check.parent = area2d
	entity_anims.health = health
	entity_anims.attack_component = attack_component 
	entity_anims.enemy_movement = enemy_movement
	
	collision_check.setup()
	health.setup()
	entity_anims.setup()
	enemy_movement.setup()


	
