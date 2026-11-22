class_name Player extends CharacterBody2D

#region Components -> Variables

# Base Components
@export var movement : Movement 
@export var input_manager : InputManager 
@export var health : Health
@export var attack_component : AttackComponent


# Visual Components/Nodes
@export var animation_manager : PlayerAnimationManager 
@export var animation_player : AnimationPlayer 

@export var sprite : Sprite2D 
@onready var sprite_texture : Texture2D = load("uid://c48qsfsytjvkm")

# UI Components
@export var status_ui: CanvasLayer
@export var ui_controller: Control

@warning_ignore("unused_signal")
signal playerSFXsignal(sigcheck : String)
var isgliding : bool

#endregion

func _ready() -> void:

	#region Assign Child Components -> Component
	#Movement.gd
	movement.input_manager = input_manager
	movement.health = health
	
	
	#Animation_manager.gd
	animation_manager.input_manager  = input_manager
	animation_manager.anim = animation_player 
	animation_manager.playerCombatData = attack_component.combatData
	animation_manager.attack_component = attack_component
	
	ui_controller.status_ui = status_ui
	status_ui.ui_controller = ui_controller
	
	input_manager.attack_component = attack_component
	
	#endregion
	
	# Call component.setup() when player is ready (Minimizes Component/Signal Assignment Errors)
	movement.setup()
	attack_component.setup()
	animation_manager.setup()
	ui_controller.setup()
	status_ui.setup()
	health.setup()
	
	health.healthHurt.connect(PlayerSoundEffects)
	playerSFXsignal.connect(PlayerSoundEffects)
	
	# Set Players' sprite to sprite_texture ( Allows for easy change )
	sprite.texture = sprite_texture

func PlayerSoundEffects(sigcheck : String):
	if sigcheck == "hurt":
		AudioManager.playSfxOS("pudHurt")
	if sigcheck == "pudJump":
		AudioManager.playSfxOS("pudJump")
	
	if sigcheck == "pudGlide" and isgliding != true:
			AudioManager.playSfxCP("pudGlide")
			isgliding = true
			print("sfx glide")
	if sigcheck == "pudGlideStop" and isgliding == true:
		AudioManager.endSfxCP("pudGlide")
		isgliding = false
