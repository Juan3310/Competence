extends Area2D

var mousePos : Vector2
var mouseTouchin : bool = false
var follow : bool = false

var isStamped : bool = false
var done : bool = false

var z_idx : int = 0
var disabled : bool

signal finished

func _ready() -> void:
	$AnimatedSprite2D.play("unstamp")


func _process(_delta: float) -> void:
	mousePos = get_global_mouse_position()
	
	if Input.is_action_pressed("Lclick") and !disabled and Variables.isLeftHandEn:
		if mouseTouchin:
			follow = true
			get_parent().move_child(self, get_parent().get_children().size() - 1)
			
		if follow and ((Input.is_action_just_pressed("Eaction") and Variables.isRightHandEn) or (Input.is_action_just_pressed("Qaction") and Variables.isThirdHandEn)):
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
	
	if isStamped and not follow and not done:
		global_position = global_position.move_toward(Vector2(1030, 450), 0.3)
		if global_position >= Vector2(1030, 450):
			done = true
	if done: 
		global_position = global_position.move_toward(Vector2(2000, 648), 100)
		await get_tree().create_timer(0.3).timeout
		queue_free()
		finished.emit()

func _on_mouse_entered() -> void:
	if not Input.is_action_pressed("Lclick"):
		mouseTouchin = true

func _on_mouse_exited() -> void:
	mouseTouchin = false


func _on_area_entered(area: Area2D) -> void:
	if get_index() < area.get_index() and area.isStamped == false:
		disabled = true
	else:
		disabled = false



func _on_area_exited(_area: Area2D) -> void:
	disabled = false
