class_name Projectile extends Node2D

@export var max_speed = 500
@export var should_accelerate = false
@export var team : GlobalConstants.Team = GlobalConstants.Team.ENEMY
#@export var affected_by_physics : bool = false
var velocity : Vector2

func _fire_static(direction: Vector2):
	velocity = max_speed * direction

func fire(direction: Vector2, force_offset: Vector2 = Vector2(0, 0)):
	if should_accelerate:
		pass
	else:
		self._fire_static(direction)

func move(delta: float) -> void:
	pass
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventController.connect("clear_projectiles", self.queue_free)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	position += velocity * delta
	#var gravity : float = get_gravity().y
	#if not is_on_floor():
	#	velocity.y += (gravity) * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player && team == GlobalConstants.Team.ENEMY:
		EventController.emit_signal("damage_player", 1) # This can just call a function on the body if we know it's of type player, although that doesn't handle the UI update inherently
		self.queue_free()
	if body is Enemy && team == GlobalConstants.Team.PLAYER:
		body.kill() # Update this later to custom damage callback function or standardize damage dealing since we're migrating to damage instead of instant kills
		self.queue_free()
	pass # Replace with function body.

func _on_lifetime_timeout() -> void:
	self.queue_free()
