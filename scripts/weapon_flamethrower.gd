class_name Flamethrower extends Weapon

@export var flame_duration : float = 1.5
@onready var projectile: Beam = $FireOffset/BeamFire

func fire(direction: Vector2) -> void:
	if current_ammo <= 0:
		print("Not enough ammo to shoot")
		return
	print("Firing flamethrower")
	
	projectile.activate()
	current_ammo -= ammo_per_attack
	EventController.emit_signal("update_ammo_count", current_ammo)

func _on_beam_fire_lifetime_timeout() -> void:
	emit_signal("attack_finished")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("attack", fire)
	projectile.team = GlobalConstants.Team.PLAYER
	projectile.damage = damage
	projectile.lifetime = flame_duration
	projectile.deactivate()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
