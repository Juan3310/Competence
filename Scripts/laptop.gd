extends Node2D

var mouseTouchin : bool

#var isTaskEn : bool = true
var progress : float = 0.0
var bar : ProgressBar 

signal finished

var mousePad : Area2D
var mousePadHovered : bool

var pcUp : bool = false

var pop : Sprite2D
var popAmount : int = 5
var isPopUp : bool = false
var hoveredAus : bool

var i = RandomNumberGenerator.new()
var k : float

func _ready() -> void:
	bar = $ProgressBar
	pop = $Popup
	mousePad = $Area2D2
	
	k = i.randf_range(5, 15)
	
	pop.get_node("PopupThingy").mouse_entered.connect(_mouse_entered_pop)
	pop.get_node("PopupThingy").mouse_exited.connect(_mouse_exited_pop)
	
	_show_popup(false)


func _process(delta: float) -> void:
	if Input.is_action_pressed("Rclick") and Variables.isLeftHandEn and mouseTouchin:
		Variables.isLeftHandEn = false
		if progress < 100:
			if !isPopUp:
				progress += 15 * delta
				bar.value = progress
		else:
			finished.emit()
			process_mode = Node.PROCESS_MODE_DISABLED
	elif (Input.is_action_just_pressed("Waction") and Variables.isThirdHandEn) and mouseTouchin:
		if progress < 100:
			if !isPopUp:
				progress += 50 * delta
				bar.value = progress
		else:
			finished.emit()
			process_mode = Node.PROCESS_MODE_DISABLED
		
	if mousePadHovered and Input.is_action_just_pressed("Lclick") and Variables.isLeftHandEn:
		pcUp = true
	elif mousePadHovered and Input.is_action_just_pressed("Lclick") and pcUp:
		pcUp = false
	
	if pcUp:
		$Sprite2D2.play("H")
		Variables.isLeftHandEn = false
		if hoveredAus and isPopUp and Input.is_action_just_pressed("Rclick"):
			_show_popup(false)
	else:
		$Sprite2D2.play("Unh")
		Variables.isLeftHandEn = true
		
	if k > 0:
		k -= 1 * delta
	if k <= 0  and popAmount > 0:
		$PopCD.start()
		popAmount -= 1
		i.randomize()
		k = i.randf_range(15,20)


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
		pop.position = Vector2(0, -84)
		isPopUp = true
	else:
		pop.visible = false
		pop.global_position = Vector2(1000, 1000)
		isPopUp = false


func _on_pop_cd_timeout() -> void:
	_show_popup(true)
	print(isPopUp)

func _mouse_entered_pop():
	hoveredAus = true
	print(hoveredAus)
func _mouse_exited_pop():
	hoveredAus = false
