extends Area2D

var mousePos : Vector2
var mouseTouchin : bool = false
var follow : bool = false

var isStamped : bool = false
var done : bool = false

var z_idx : int = 0
var disabled : bool

func _ready() -> void:
	$AnimatedSprite2D.play("unstamp")


func _process(delta: float) -> void:
	mousePos = get_global_mouse_position()
	
	if Input.is_action_pressed("Lclick") and !disabled and Variables.isLeftHandEn:
		if mouseTouchin:
			follow = true
			get_parent().move_child(self, get_parent().get_children().size() - 1)
			
			if (Input.is_action_just_pressed("Eaction") and Variables.isRightHandEn) or (Input.is_action_just_pressed("Qaction") and Variables.isThirdHandEn):
				if not isStamped:
					isStamped = true
					$AnimatedSprite2D.play("stamp")
	else:
		follow = false
		
	if follow:
		global_position = global_position.move_toward(mousePos, 50)
		var tween = get_node(".").create_tween()
		tween.tween_property($AnimatedSprite2D, "scale", Vector2(3.3, 3.3), .1)
	else:
		var tween = get_node(".").create_tween()
		tween.tween_property($AnimatedSprite2D, "scale", Vector2(3, 3), .1)
	
	if isStamped and not follow:
		global_position = global_position.move_toward(Vector2.ZERO, 1)
	
	if isStamped and global_position == Vector2.ZERO:
		done = true
	else:
		done = false

func _on_mouse_entered() -> void:
	if not Input.is_action_pressed("Lclick"):
		mouseTouchin = true

func _on_mouse_exited() -> void:
	mouseTouchin = false


func _on_area_entered(area: Area2D) -> void:
	if get_index() < area.get_index():
		disabled = true
	else:
		disabled = false



func _on_area_exited(area: Area2D) -> void:
	disabled = false
