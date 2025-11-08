extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Change State Pig"
	pressed.connect(_button_pressed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _button_pressed():
	var pig = get_parent().get_node('AngryPig')
	pig.set_status('normal' if pig.status == 'angry' else 'angry')
	
