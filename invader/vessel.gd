extends CharacterBody2D

signal shoot(from)

@onready var marker_2d: Marker2D = $Marker2D


func _process(_delta: float) -> void:
	var dx=0
	if Input.is_action_pressed("left"):
		dx=-1
	if Input.is_action_pressed("right"):
		dx=1
	if Input.is_action_pressed("boost"):
		dx=dx*2
	if Input.is_action_just_pressed("action"):
		shoot.emit(marker_2d.global_position)
	var collision=move_and_collide(Vector2.RIGHT*dx)
	if collision:
		var collider = collision.get_collider()

		# Check if we hit the player's paddle
		if collider.is_in_group("enemy"):
			get_tree().reload_current_scene()
