extends Node

var isRightHandEn : bool = true
var isLeftHandEn : bool = true
var isThirdHandEn : bool = false

var isPCEn : bool = false
var isFonEn : bool = false
var isCofEn : bool = false
var isPrintEn : bool = false
var tasks := []

var round : int = 0

var gameTimeLen : float = 60

func _ready() -> void:
	tasks = [isPCEn, isFonEn, isCofEn, isPrintEn]


func reset():
	for i in range(tasks.size()):
		tasks[i] = false
	isThirdHandEn = false
	gameTimeLen = 60
	round = 0
	
func boost_end():
	for timer in get_tree().get_nodes_in_group("timers"):
			timer.wait_time /= 0.8
