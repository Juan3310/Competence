extends Area2D

var printTimer : Timer

var docs : PackedScene = load("res://Scenes/doc_sheet.tscn")
var canPrint : bool = false

var item : Area2D

func _ready() -> void:
	printTimer = $PrintingTime


func _process(delta: float) -> void:
	if not printTimer.is_stopped():
		canPrint = false
		if printTimer.time_left <= 0.1:
			var doc = docs.instantiate()
			doc.global_position = global_position
			get_parent().add_child(doc)
			printTimer.stop()
			
	if (Input.is_action_just_pressed("Raction") and Variables.isRightHandEn) or (Input.is_action_just_pressed("Waction") and Variables.isThirdHandEn):
		if canPrint and !item.isStamped:
			printTimer.start()


func _on_area_entered(area: Area2D) -> void:
	canPrint = true
	item = area


func _on_area_exited(area: Area2D) -> void:
	canPrint = false
