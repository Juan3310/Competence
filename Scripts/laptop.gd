extends Node2D

var mouseTouchin : bool

var isTakEn : bool = true
var progress : float = 0.0
var bar : ProgressBar 

func _ready() -> void:
	bar = $ProgressBar


func _process(delta: float) -> void:
	if (Input.is_action_pressed("Rclick")) and mouseTouchin:
		Variables.isLeftHandEn = false
		if isTakEn and progress < 100:
			progress += 15 * delta
			bar.value = progress
		else:
			print("task complete")
	elif (Input.is_action_just_pressed("Waction") and Variables.isThirdHandEn) and mouseTouchin:
		if isTakEn and progress < 100:
			progress += 50 * delta
			bar.value = progress
		else:
			print("task complete")
	else:
		Variables.isLeftHandEn = true


func _on_mouse_entered() -> void:
	mouseTouchin = true


func _on_mouse_exited() -> void:
	mouseTouchin = false
