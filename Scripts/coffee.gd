extends Node2D

var isEn : bool = false

var mouseTouchin : bool

var canMake : bool = true

signal on_coffee
signal be_made

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if mouseTouchin and Input.is_action_just_pressed("Lclick") and Variables.isLeftHandEn:
		queue_free()
		$CD.start()
		on_coffee.emit()
		canMake = false
	
	if $CD.time_left == 0 and canMake and isEn:
		be_made.emit()
		





func _on_mouse_entered() -> void:
	mouseTouchin = true

func _on_mouse_exited() -> void:
	mouseTouchin = false


func _on_cd_timeout() -> void:
	canMake = true
