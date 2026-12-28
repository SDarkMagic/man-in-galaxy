class_name Raygun extends Weapon

@export var current_mode: GlobalConstants.GunModes = GlobalConstants.GunModes.RAYGUN

func fire(direction: Vector2) -> void:
	if current_ammo <= 0:
		print("Not enough ammo to shoot")
		return
	print("Firing raygun")
	var should_parent_projectile: bool = false
	match current_mode:
		GlobalConstants.GunModes.RAYGUN:
			pass
		GlobalConstants.GunModes.GRAV_GUN:
			should_parent_projectile = true
		GlobalConstants.GunModes.FLAMETHROWER:
			should_parent_projectile = true
		GlobalConstants.GunModes.CHARGE_BEAM:
			should_parent_projectile = true
			
	var projectile = _instantiate_projectile(projectile_scene, should_parent_projectile)
	if projectile is Projectile:
		projectile.fire(direction)
	elif projectile is Beam:
		projectile.activate()
	current_ammo -= ammo_per_attack
	EventController.emit_signal("update_ammo_count", current_ammo)
	emit_signal("attack_finished")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("attack", fire)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
