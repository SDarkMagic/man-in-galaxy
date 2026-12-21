class_name Flamethrower extends Weapon

@export var flame_duration : float = 1.5

func fire(direction: Vector2) -> void:
	if current_ammo <= 0:
		print("Not enough ammo to shoot")
		return
	print("Firing flamethrower")
	var projectile = _instantiate_projectile(projectile_scene, true)
	
	if projectile is Projectile:
		projectile.fire(direction)
	elif projectile is Beam:
		projectile.lifetime = flame_duration
		projectile.activate()
	current_ammo -= ammo_per_attack
	EventController.emit_signal("update_ammo_count", current_ammo)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("attack", fire)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
