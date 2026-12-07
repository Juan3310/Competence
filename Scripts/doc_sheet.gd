extends Area2D

var mousePos : Vector2
var mouseTouchin : bool = false
var follow : bool = false

var isStamped : bool = false
var done : bool = false

func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	mousePos = get_global_mouse_position()
	
	if Input.is_action_pressed("Lclick"):
		if mouseTouchin:
			follow = true
		
			if Input.is_action_just_pressed("Eaction") and Variables.isRightHandEn:
				if not isStamped:
					isStamped = true
	else:
		follow = false
		
	if follow:
		global_position = global_position.move_toward(mousePos, 50)
		var tween = get_node(".").create_tween()
		tween.tween_property($Sprite2D, "scale", Vector2(1.3, 1.3), .1)
	else:
		var tween = get_node(".").create_tween()
		tween.tween_property($Sprite2D, "scale", Vector2(1, 1), .1)
	
	if isStamped and not follow:
		global_position = global_position.move_toward(Vector2.ZERO, 1)
	
	if isStamped and global_position == Vector2.ZERO:
		done = true
	else:
		done = false

func _on_mouse_entered() -> void:
	mouseTouchin = true

func _on_mouse_exited() -> void:
	mouseTouchin = false


func _on_area_entered(area: Area2D) -> void:
	area.allow = false
	
