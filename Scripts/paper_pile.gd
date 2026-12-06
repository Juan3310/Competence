extends Node2D

var docs : PackedScene = load("res://Scenes/doc_sheet.tscn")
var currDoc

var mouseTouchin : bool

var i = RandomNumberGenerator.new()

func _ready() -> void:
	i.randomize()
	i = 15
	var doc = docs.instantiate()
	doc.global_position = self.global_position
	get_parent().add_child.call_deferred(doc)
	currDoc = doc
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if mouseTouchin and Input.is_action_just_pressed("Lclick") and i > 0 and currDoc.isStamped == true:
		var doc = docs.instantiate()
		doc.global_position = self.global_position
		get_parent().add_child(doc)
		currDoc = doc
		i -= 1
	
	if i <= 0:
		queue_free()


func _on_mouse_entered() -> void:
	mouseTouchin = true


func _on_mouse_exited() -> void:
	mouseTouchin = false
