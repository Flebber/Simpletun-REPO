extends Node
class_name AttackComponent

@export var owner_entity : Node
@export var owner_name : String

@export var colllision_check : CollisionCheck
@export var combat_damage: CombatDamage
@export var attack_effect: AttackEffect

@export var animation_player: AnimationPlayer
@export var collision_shape_2d: CollisionShape2D
@export var hurt_box: Area2D

@export var combatData : CombatData
@export var atkEffectData : AttackEffectData

var is_attacking: bool = false

# Parent = Entity that has this combat compoennt
var parent : Node
var targets : Array

var atkdir : Vector2

signal attackGo(dir : Vector2)	# Signal which will emit when the parent wants to attack, takes the direction of the attack as a Vector2
signal atkEffectGo(pos : Vector2, dir : Vector2)

# Parent sends signal to atk, determines direction of attack, plays animation, checks if there is a area colliding, deals damage 
# This will be fully modular, Not primarily input managed, Just signals

# Setup Components and Parent gets assigned 
func setup():
	
	parent = get_parent()
	
	var components : Array = [
		owner_entity,
		owner_name,
		colllision_check,
		combat_damage,
		attack_effect,
		animation_player,
		collision_shape_2d,
		hurt_box,
		combatData,
		atkEffectData
	]
	#for i in components:
		#if i == null:
			#print(i, " is null for ", owner_entity)
		#else:
			#print(i, " is not nulls for", owner_entity)
			
	colllision_check.setup() 
	combat_damage.setup()
	attack_effect.setup()

	colllision_check.owner_entity = owner_entity
	combat_damage.amount = combatData.dmgAmount
	

	attack_effect.effect.sprite_frames = atkEffectData.effectSpriteSheet
	print(owner_entity, " is the owner entity")
	
	attackGo.connect(attackStart)


# Attack signal gets emitted, now attack (using a local inpput whilst testing)
func attackStart(dir):
	# Prevent another attack from starting
	if is_attacking:
		return
	is_attacking = true
	
	# Place the hurtbox in the desired position
	#hurt_box.position = parent.position + (combatData.initialPos * dir)
	hurt_box.position = parent.position + ((combatData.initialPos * dir) + (owner_entity.velocity * 0.2))

	# Wait 2 phys frames cus 1 doesnt work for some reason
	await get_tree().physics_frame
	await get_tree().physics_frame
	atkEffectGo.emit(hurt_box.position, dir)
	
	
	# Collision Checks/Logs Targets
	colllision_check.scanCollision()
	targets = colllision_check.scannedCollsions

	
	
	# Account for firerate
	for i in range(combatData.atkRateFPS):
		await get_tree().physics_frame
	

	# Logged Targets Receive Damage using the Combat_damage component
	combat_damage.damage_targets(targets)

	# Attack Ends
	is_attacking = false
