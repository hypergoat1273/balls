extends Node2D

var x = 0
var rigid = preload("res://rigid_body_2d.tscn")




func _physics_process(delta: float) -> void:
	#if $Timer.is_stopped():
		#if x <= 1900:
			#x+=3
		#else:
			#$Timer.start()
	#if $Timer.is_stopped() == false:
		#if x>=5:
			#x-=3
	#if x <= 5:
		#$Timer.stop()
	if $Timer.is_stopped():
		spawn(1)
		$Timer.start()
	

func spawn(amount):
	while amount > 0:
		var child = rigid.instantiate()
		self.add_child(child)
		child.global_position = Vector2(randf_range(100,1800),0)
		amount-=1
