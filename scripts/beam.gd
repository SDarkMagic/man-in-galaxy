class_name Beam extends Node2D

@export var team : GlobalConstants.Team = GlobalConstants.Team.ENEMY
@export var lifetime : float = 1.5
@export var ammo_to_consume : int = 0
@export var damage : int = 1

signal lifetime_timout()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventController.connect("clear_projectiles", self.queue_free)

func activate() -> void:
	$".".visible = true
	$Area2D.set_deferred("monitoring", true)
	$Area2D.monitorable = true
	$Lifetime.wait_time = lifetime
	$Lifetime.start()

func deactivate() -> void:
	$".".visible = false
	$Area2D.set_deferred("monitoring", false)
	$Area2D.monitorable = false
	$Lifetime.paused = false
	$Lifetime.stop()
	#queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func is_lifetime_paused() -> bool:
	return $Lifetime.paused

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player && team == GlobalConstants.Team.ENEMY:
		EventController.emit_signal("damage_player", damage) # This can just call a function on the body if we know it's of type player, although that doesn't handle the UI update inherently
	elif body is Enemy && team == GlobalConstants.Team.PLAYER:
		body.take_damage(damage)
	else:
		return # Return early here to avoid removing projectiles that enter a body but don't match any of our conditions

func pause() -> void:
	$Lifetime.paused = true
	$Area2D.set_deferred('monitoring', false)

func resume() -> void:
	$Lifetime.paused = false
	$Area2D.set_deferred('monitoring', true)

func _on_lifetime_timeout() -> void:
	emit_signal("lifetime_timout")
	deactivate()
