extends CharacterBody2D

func _process(delta: float) -> void:
	var dx=0
	if Input.is_action_pressed("left"):
		dx=-1
	if Input.is_action_pressed("right"):
		dx=1
	if Input.is_action_pressed("boost"):
		dx=dx*2
	move_and_collide(Vector2.RIGHT*dx)
