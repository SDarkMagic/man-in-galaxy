class_name Weapon extends Node2D

@export var max_ammo : int = 5
@export var ammo_per_attack : int = 1
@export var damage : int = 1
@export var projectile_scene : PackedScene
@export var weapon_type : GlobalConstants.GunModes
@export var is_unlocked : bool = false
var projectile_collision_callback : Callable
@onready var current_ammo : int = max_ammo

signal attack(direction: Vector2)
signal attack_finished() # Connected to by the player to determine when we can do other things

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _attack(direction: Vector2):
	emit_signal("attack", direction) # Emits a signal so we can run callbacks from the weapons internal attack function. Let's us make more dynamic weapon scripts and functionality without needing to create several different classes for each one

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _instantiate_projectile(projectile_scene: PackedScene, parented: bool = false):
	var projectile = projectile_scene.instantiate()
	projectile.team = GlobalConstants.Team.PLAYER
	projectile.damage = damage
	
	if projectile_collision_callback:
		projectile.connect("collision", projectile_collision_callback)
	
	if parented:
		projectile.position = $FireOffset.position
		$".".add_child(projectile)
	else:
		projectile.position = $FireOffset.global_position
		get_tree().root.add_child(projectile)
	return projectile
