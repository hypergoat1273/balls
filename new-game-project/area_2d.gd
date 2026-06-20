extends RigidBody2D
signal spawnplz

var rigid = preload("res://rigid_body_2d.tscn")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if $Timer2.is_stopped():
		spawn(2)
		$Timer2.start()
	$Node.apply_scale(Vector2(0.9,0.9))
	$CollisionShape2D.apply_scale(Vector2(0.9,0.9))
	#if body.is_in_group("floor"):
		#queue_free()

func _physics_process(delta: float) -> void:
	if $Timer.is_stopped():
		queue_free()


func spawn(amount):
	while amount > 0:
		var child = rigid.instantiate()
		self.add_child(child)
		child.global_position = global_position
		child.scale = global_scale*0.9
		amount-=1
