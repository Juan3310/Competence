extends Node2D

var coffee : PackedScene = load("res://Scenes/coffee.tscn")
var cofDrank : bool = false

var docsFin : int = 0
var docsNeeded : int

var callsNeeded : int
var callsMade : bool = false

var mailDone : bool = false

func _ready() -> void:
	Variables.round += 1
	$GameTime.wait_time = Variables.gameTimeLen
	$GameTime.start()
	
	$Win.visible = false
	$PaperPile.i = 4 + Variables.round
	callsNeeded = 1 + Variables.round
	if !Variables.tasks[2]:
		$Coffee.process_mode = Node.PROCESS_MODE_DISABLED
		cofDrank = true
	if !Variables.tasks[0]:
		$Laptop.process_mode = Node.PROCESS_MODE_DISABLED
		mailDone = true
	else:
		get_node("Laptop").finished.connect(_on_pc_fin)
	if !Variables.tasks[3]:
		$Printer.process_mode = Node.PROCESS_MODE_DISABLED
		docsNeeded = $PaperPile.i
	else:
		$Printer.printies = 1 + Variables.round
		docsNeeded = $PaperPile.i + $Printer.printies 
	if !Variables.tasks[1]:
		$DaFon.process_mode = Node.PROCESS_MODE_DISABLED
		callsMade = true
	else:
		get_node("DaFon").finished.connect(_on_fon_fin)
		$DaFon.t = callsNeeded
	
func _process(_delta: float) -> void:
	$Label.text = "time left: " + str(int($GameTime.time_left))
	
	if has_node("Coffee"): 
		if !get_node("Coffee").is_connected("queue_new", _on_coffee_queue_new):
			get_node("Coffee").queue_new.connect(_on_coffee_queue_new)
	for i in get_children():
		if i.is_in_group("Sheets"):
			if !i.is_connected("finished", _on_doc_fin):
				i.finished.connect(_on_doc_fin)
	
	if Input.is_action_just_pressed("Escaction"):
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")

	
	$Sprite2D/CoffeeProgress.text = str(int($CoffeeCD.time_left))
	
	if _finished_all():
		$GameTime.stop()
		$Win.play("Win")
		$Win.visible = true
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_file("res://Scenes/next_lvl.tscn")
	elif not _finished_all() and $GameTime.time_left == 0:
		$GameTime.stop()
		$Win.play("Lose")
		$Win.visible = true
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func _on_coffee_queue_new() -> void:
	$CoffeeCD.start()
	$CoffeeBoost.start()
	for timer in get_tree().get_nodes_in_group("timers"):
			timer.wait_time *= 0.8
			print(timer.wait_time)
	cofDrank = true

func _on_coffee_cd_timeout() -> void:
	var cof = coffee.instantiate()
	add_child(cof)
	cof.position = Vector2(185, 105)

func _on_doc_fin() -> void:
	docsFin += 1
func _on_fon_fin() -> void:
	callsMade = true
func _on_pc_fin() -> void:
	mailDone = true

func _finished_all() -> bool:
	if docsFin == docsNeeded and mailDone and callsMade and cofDrank:
		return true
	else: return false


func _on_coffee_boost_timeout() -> void:
	Variables.boost_end()
