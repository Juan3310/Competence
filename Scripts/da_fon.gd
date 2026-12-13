extends Node2D

var spamsTimer : Timer
var s : int = 5


var t : int
signal finished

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
	spamsTimer.start()
	
	$Sprite.play("Main")

func _process(_delta: float) -> void:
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
		$Sprite.play("Spam")
		durTimer.start()
		
	if t > 0:
		if Input.is_action_just_pressed("Raction") or Input.is_action_just_pressed("Waction"):
			if isFonUp and canHang:
				$Sprite.play("Clint")
				durTimer.start()
	else:
		finished.emit()
	
	if durTimer.time_left == 0: 
		canHang = true
		$Sprite.play("Main")
	else: canHang = false
		
func _fon_goes(up : bool):
	if up:
		$Sprite.play("Main")
		var tween = get_node(".").create_tween()
		tween.tween_property(self, "position", Vector2(935, 550), .5)
		isFonUp = true
		Variables.isRightHandEn = false
	else:
		var tween = get_node(".").create_tween()
		tween.tween_property(self, "position", Vector2(935, 750), .5)
		isFonUp = false
		Variables.isRightHandEn = true


func _on_call_dur_timeout() -> void:
	t -= 1
