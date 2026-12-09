extends Node2D

var mouseTouchin : bool

var isTaskEn : bool = true
var progress : float = 0.0
var bar : ProgressBar 

var mousePad : Area2D
var mousePadHovered : bool

var pcUp : bool = false

var pop : Area2D
var popAmount : int = 2

var i = RandomNumberGenerator.new()
var k : float

func _ready() -> void:
	bar = $ProgressBar
	pop = $PopupThingy
	mousePad = $Area2D2
	
	k = i.randf_range(3, 5)
	
	_show_popup(false)


func _process(delta: float) -> void:
	if Input.is_action_pressed("Rclick") and Variables.isLeftHandEn and mouseTouchin:
		Variables.isLeftHandEn = false
		if isTaskEn and progress < 100:
			progress += 15 * delta
			bar.value = progress
		else:
			print("task complete")
	elif (Input.is_action_just_pressed("Waction") and Variables.isThirdHandEn) and mouseTouchin:
		if isTaskEn and progress < 100:
			progress += 50 * delta
			bar.value = progress
		else:
			print("task complete")
		
	if mousePadHovered and Input.is_action_just_pressed("Lclick") and Variables.isLeftHandEn:
		pcUp = true
	elif mousePadHovered and Input.is_action_just_pressed("Lclick") and pcUp:
		pcUp = false
	
	if pcUp:
		Variables.isLeftHandEn = false
		if pop.mouse_entered and Input.is_action_just_pressed("Rclick") and Variables.isLeftHandEn == false:
			_show_popup(false)
	else:
		Variables.isLeftHandEn = true
		
	if isTaskEn and k > 0:
		k -= 1 * delta
	if k <= 0  and popAmount > 0:
		$PopCD.start()
		popAmount -= 1
		i.randomize()
		k = i.randf_range(20,25)


func _on_mouse_entered() -> void:
	mouseTouchin = true


func _on_mouse_exited() -> void:
	mouseTouchin = false


func _on_mouse_pad_hovered() -> void:
	mousePadHovered = true

func _on_mouse_pad_exited() -> void:
	mousePadHovered = false
	
func _show_popup(yes: bool):
	if yes:
		pop.visible = true
		pop.position = Vector2(0, -65)
	else:
		pop.visible = false
		pop.global_position = Vector2(1000, 1000)


func _on_pop_cd_timeout() -> void:
	_show_popup(true)
	print(true)
