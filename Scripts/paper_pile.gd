extends Node2D

var docs : PackedScene = load("res://Scenes/doc_sheet.tscn")

var mouseTouchin : bool

var i : int


func _process(_delta: float) -> void:
	if mouseTouchin and Input.is_action_just_pressed("Lclick") and Variables.isLeftHandEn and i > 0:
		var doc = docs.instantiate()
		doc.add_to_group("Sheets")
		doc.global_position = self.global_position
		get_parent().add_child(doc)
		i -= 1
	
	if i <= 0:
		queue_free()


func _on_mouse_entered() -> void:
	mouseTouchin = true


func _on_mouse_exited() -> void:
	mouseTouchin = false
