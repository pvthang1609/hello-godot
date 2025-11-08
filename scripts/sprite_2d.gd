extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var speed = 400
var angular_speed = PI

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_left"):
		rotation += angular_speed * delta
	if Input.is_action_pressed("ui_right"):
		rotation -= angular_speed * delta
