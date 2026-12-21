extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventController.connect('update_ammo_count', on_ammo_count_updated)

func on_ammo_count_updated(ammo_count: int) -> void:
	$ammo_count.text = str(ammo_count)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$pos_x.text = str($"../../Player".global_position.x)
	$pos_y.text = str($"../../Player".global_position.y)
