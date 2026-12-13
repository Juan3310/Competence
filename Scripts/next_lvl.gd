extends Control

var Ofis : PackedScene = load("res://Scenes/office.tscn")

var l = []

func _ready() -> void:
	l = $VBoxContainer.get_children()
	#tasks = [isPCEn, isFonEn, isCofEn, isPrintEn]
	if Variables.tasks[1]:
		l.erase($VBoxContainer/Fon)
	if Variables.tasks[0]:
		l.erase($VBoxContainer/Laptop)
	if Variables.tasks[2]:
		l.erase($VBoxContainer/Coffee)
	if Variables.tasks[3]:
		l.erase($VBoxContainer/Printer)
	if Variables.isThirdHandEn:
		l.erase($VBoxContainer/ThirdHand)

	if len(l) > 2:
		for i in range(2):
			l.erase(l.pick_random())
			Variables.gameTimeLen += 10
	elif len(l) == 0:
		Variables.gameTimeLen -= 10
		$BoxContainer/Button.text = "Infinite mode"

	for k in l:
		k.visible = true
#tasks = [isPCEn, isFonEn, isCofEn, isPrintEn]
func _on_fon_toggled(_toggled_on: bool) -> void:
	Variables.tasks[1] = true
	$VBoxContainer/Fon.queue_free()

func _on_printer_toggled(_toggled_on: bool) -> void:
	Variables.tasks[3] = true
	$VBoxContainer/Printer.queue_free()

func _on_coffee_toggled(_toggled_on: bool) -> void:
	Variables.tasks[2] = true
	$VBoxContainer/Coffee.queue_free()

func _on_laptop_toggled(_toggled_on: bool) -> void:
	Variables.tasks[0] = true
	$VBoxContainer/Laptop.queue_free()


func _on_button_pressed() -> void:
	get_tree().change_scene_to_packed(Ofis)


func _on_third_hand_pressed() -> void:
	Variables.isThirdHandEn = true
	$VBoxContainer/ThirdHand.queue_free()
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Escaction"):
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")
