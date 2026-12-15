class_name Raygun extends Node2D

@export var projectile_scene : PackedScene

func fire(direction: Vector2) -> void:
	print("Firing raygun")
	var projectile: Projectile = _instantiate_projectile()
	projectile.fire(direction)

func _instantiate_projectile() -> Node2D:
	var projectile = projectile_scene.instantiate()
	#projectile.max_speed = projectile_speed
	projectile.position = $FireOffset.global_position
	get_tree().root.add_child(projectile)
	return projectile

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
