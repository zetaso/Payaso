extends Panel

@onready var left_handle: NinePatchRect = $LeftHandle
@onready var right_handle: NinePatchRect = $RightHandle
@onready var down_handle: NinePatchRect = $DownHandle
#@onready var up_handle: NinePatchRect = $UpHandle

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	if mouse_pos.x <= 64:
		Input.action_press("look_left")
	else:
		Input.action_release("look_left")
	
	if mouse_pos.x >= get_window().size.x - 64:
		Input.action_press("look_right")
	else:
		Input.action_release("look_right")
	
	#if mouse_pos.y <= 64:
	#	Input.action_press("look_up")
	#else:
	#	Input.action_release("look_up")
	
	if mouse_pos.y >= get_window().size.y - 64:
		Input.action_press("look_down")
	else:
		Input.action_release("look_down")
