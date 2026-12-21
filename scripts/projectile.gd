class_name Projectile extends Node2D

@export var max_speed = 500
@export var should_accelerate = false
@export var team : GlobalConstants.Team = GlobalConstants.Team.ENEMY
var damage : int = 1
#@export var affected_by_physics : bool = false
var velocity : Vector2

signal collision(hit_ent)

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
	self.emit_signal("collision", body)
	# TODO: Figure out better logic for dynamically deciding whether or not we want a projectile to be destroyed on collisions with different things. This should allow for the dissolution of the beam class
	if body is TileMapLayer:
		pass # We want to destroy projectiles on terrain collision
	elif body is Player && team == GlobalConstants.Team.ENEMY:
		EventController.emit_signal("damage_player", damage) # This can just call a function on the body if we know it's of type player, although that doesn't handle the UI update inherently
	elif body is Enemy && team == GlobalConstants.Team.PLAYER:
		body.take_damage(damage) # Update this later to custom damage callback function or standardize damage dealing since we're migrating to damage instead of instant kills
	else:
		return # Return early here to avoid removing projectiles that enter a body but don't match any of our conditions
	self.queue_free()

func _on_lifetime_timeout() -> void:
	self.queue_free()
