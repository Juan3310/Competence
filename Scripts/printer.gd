extends Area2D

var printTimer : Timer

var docs : PackedScene = load("res://Scenes/doc_sheet.tscn")
var canPrint : bool = false
var printies : int

var item : Area2D

func _ready() -> void:
	$Label.visible = false
	printTimer = $PrintingTime


func _process(_delta: float) -> void:
	if not printTimer.is_stopped():
		canPrint = false
		if printTimer.time_left <= 0.1:
			var doc = docs.instantiate()
			doc.global_position = Vector2(950, 200)
			get_parent().add_child(doc)
			printTimer.stop()
	
	if $PrintingTime.is_stopped():
		$Label.visible = false
	else:
		$Label.visible = true
		$Label.text = str(int($PrintingTime.time_left))
	
	if (Input.is_action_just_pressed("Raction") and Variables.isRightHandEn) or (Input.is_action_just_pressed("Waction") and Variables.isThirdHandEn):
		if canPrint and !item.isStamped and printies > 0:
			printTimer.start()
			printies -= 1


func _on_area_entered(area: Area2D) -> void:
	canPrint = true
	item = area


func _on_area_exited(_area: Area2D) -> void:
	canPrint = false
