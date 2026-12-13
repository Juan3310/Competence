extends Node2D

var mouseTouchin : bool

var canMake : bool = true

signal on_coffee
signal queue_new


func _process(_delta: float) -> void:
	if mouseTouchin and Input.is_action_just_pressed("Lclick") and Variables.isLeftHandEn:
		queue_free()
		on_coffee.emit()
		queue_new.emit()
		
func _on_mouse_entered() -> void:
	mouseTouchin = true

func _on_mouse_exited() -> void:
	mouseTouchin = false
