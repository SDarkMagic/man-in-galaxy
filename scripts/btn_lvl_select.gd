class_name  LevelSelectButton extends TextureButton

@export var level : PackedScene
@export var level_name : String
@export var is_hidden : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.pressed.connect(start_level)
	if is_hidden:
		hide()

func start_level() -> void:
	GameManager.load_scene(level)
	return

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
