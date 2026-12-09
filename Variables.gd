extends Node

var isRightHandEn : bool = true
var isLeftHandEn : bool = true
var isThirdHandEn : bool = true

var coffee : Node2D
var coffeeTimer : Timer
var started := false

var boostValue : float = 0.8

func _ready() -> void:
	coffee = $/root/Office/Coffee
	coffeeTimer = $/root/Office/CoffeeBoost
	coffee.on_coffee.connect(when_on_coffee)
	coffeeTimer.timeout.connect(on_timeout)


func _process(delta: float) -> void:
	if started == true:
		for timer in get_tree().get_nodes_in_group("timers"):
			timer.wait_time *= boostValue
			print(timer.wait_time)
		started = false
	
func when_on_coffee():
	coffeeTimer.start()
	started = true
	
func on_timeout():
	for timer in get_tree().get_nodes_in_group("timers"):
		timer.wait_time /= boostValue
		print(timer.wait_time)
