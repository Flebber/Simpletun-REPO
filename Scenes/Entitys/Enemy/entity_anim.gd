extends AnimationPlayer
class_name EntityAnims

# Component Variables (Parent Assigns Them or @export )#
var parent : CharacterBody2D

var health : Health
var attack_component : AttackComponent
var combatData : CombatData
var enemy_movement : EntityMovement

var attacking : bool
var owner_name : String

@export var directional_movement : bool
@export var directional_combat : bool

# Failsafes and Signal Connects
func setup():
	parent = get_parent()

	if health == null:
		print("no health for enemy anim")
		return
		
	#entity_dead.connect(dead_animation)
	attack_component.attackGo.connect(combat_animation)
	animation_finished.connect(waitForAnim)


func _process(_delta: float) -> void:
	# Death Flag
	if parent.is_dead:
		return
	if attacking:
		return
	
	movement_animation()

# Walk, Idle, Jump, Glide Animations
func movement_animation():
	if directional_movement == false:
		if enemy_movement.is_moving:
				current_animation = "%s/move" % owner_name

#region Directional Movement
	#var xdir = enemy_movement.dir.x
	#
	## Walk Left
	#if current_animation != "entity/jump":
		#if xdir == -1:
			#current_animation = "entity/walk_left"
				#
		## Walk Right
		#elif xdir == 1:
			#current_animation = "entity/walk_right"
#
		## Idle Animation
		#elif current_animation != "entity/jump":
			#current_animation = "entity/idle"
#
	## Jump Animation
	#if enemy_movement.jumped:
		#current_animation = "entity/jump"
		#parent.entitySFXsignal.emit("pudJump")
#endregion


# Death Animation and Set Flags {Connected to entity_dead}
func dead_animation():
	#is_entity_dead = true
	current_animation = "entity/dead"
	
func combat_animation(dir : Vector2):
	if attacking: #or is_entity_dead:
		return
		
	attacking = true
	var atkSubType : String = combatData.getAtkSubTypeString()
	var animation_name : String
	
#region Directional Anims
	if dir.x > 0:
		print("entity/atk_%s_right" % atkSubType)
		animation_name = "entity/atk_%s_right" % atkSubType
	elif dir.x < 0:
		print("entity/atk_%s_left" % atkSubType)
		animation_name = "entity/atk_%s_left" % atkSubType
	else:
		attacking = false
		return
	play(animation_name)
#endregion

func waitForAnim(anim_name: StringName) -> void:
	if String(anim_name).begins_with("entity/atk_"):
		attacking = false
