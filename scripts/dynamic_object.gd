class_name DynamicObject extends AnimatableBody2D

var velocity : Vector2
var is_grabbed : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func grab(grabber: Node2D) -> void:
	reparent(grabber)
	is_grabbed = true
	$CollisionShape2D.disabled = true
	return

func release() -> void:
	is_grabbed = false
	$CollisionShape2D.disabled = false
	reparent(get_tree().root)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if not is_grabbed:
		#velocity.y = get_gravity().y
		pass
	#position += velocity
	print(velocity)
