class_name Gravgun extends Weapon

@export var extend_duration : float = 1.5
var is_active : bool = false
var held_object
@onready var projectile : Beam = $'FireOffset/BeamGravity'

func fire(direction: Vector2) -> void:
	if is_active && projectile.is_lifetime_paused():
		projectile.deactivate()
		is_active = false
		emit_signal("attack_finished")
		if not held_object:
			return
		held_object.release()
		held_object = null
		return
	if current_ammo <= 0:
		print("Not enough ammo to shoot")
		return
	print("Firing gravgun")
	
	projectile.activate()
	is_active = true
	current_ammo -= ammo_per_attack
	EventController.emit_signal("update_ammo_count", current_ammo)

func _on_beam_fire_lifetime_timeout() -> void:
	emit_signal("attack_finished")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("attack", fire)
	projectile.lifetime = extend_duration
	projectile.team = GlobalConstants.Team.PLAYER
	projectile.deactivate()

func _on_body_entered_projectile_area(body: Node2D) -> void:
	projectile.pause()
	if body is DynamicObject:
		print("Dynamic object")
		body.grab(projectile)
		held_object = body
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
