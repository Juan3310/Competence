extends Node2D

var coffee : PackedScene = load("res://Scenes/coffee.tscn")
var coffeeRef : Node2D

func _ready() -> void:
	coffeeRef = $Coffee
	coffeeRef.be_made.connect(_make_coffee)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _make_coffee():
	var cof = coffee.instantiate()
	add_child(cof)
	cof.position = Vector2(88, 80)
	
