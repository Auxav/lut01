extends Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var pos = Vector2(0,0)
	
	if Input.is_action_pressed("ui_up"):
		pos.y -= 60 * delta
	if Input.is_action_pressed("ui_down"):
		pos.y += 60 * delta
	if Input.is_action_pressed("ui_right"):
		pos.x += 60 * delta
	if Input.is_action_pressed("ui_left"):
		pos.x -= 60 * delta
		
	$Icon.position += pos.normalized()
