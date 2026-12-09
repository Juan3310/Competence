extends Node2D

var areSpamsEn : bool
var spamsTimer : Timer
var s : int = 3

var isTaskEn : bool = true
var t : int = 3

var canHang : bool

var durTimer : Timer

var isFonUp : bool = false

var i = RandomNumberGenerator.new()

func _ready() -> void:
	spamsTimer = $SpamsCD
	durTimer = $CallDur
	i.randomize()
	
	i = randi_range(10, 25)
	spamsTimer.wait_time = i


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Spaceaction"):
		if !isFonUp:
			_fon_goes(true)
		elif isFonUp and canHang:
			_fon_goes(false)

	if spamsTimer.time_left == 0 and s > 0 and canHang:
		s -= 1
		i = randi_range(10, 25)
		spamsTimer.wait_time = i
		spamsTimer.start()
		_fon_goes(true)
		durTimer.start()
		
	if Input.is_action_just_pressed("Raction"):
		if isFonUp and isTaskEn and canHang:
			if t <= 0:
				print("task complete")
			else:
				durTimer.start()
				t -= 1
	
	if durTimer.time_left == 0: canHang = true
	else: canHang = false
		
func _fon_goes(up : bool):
	if up:
		var tween = get_node(".").create_tween()
		tween.tween_property(self, "position", Vector2(935, 580), .5)
		isFonUp = true
		Variables.isRightHandEn = false
	else:
		var tween = get_node(".").create_tween()
		tween.tween_property(self, "position", Vector2(935, 715), .5)
		isFonUp = false
		Variables.isRightHandEn = true
