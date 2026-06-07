class_name Bullet
extends CharacterBody2D

func _process(delta: float) -> void:
	var collision = move_and_collide(Vector2.UP* 256 * delta)

	if collision:
		var collider = collision.get_collider()

		# Check if we hit the player's paddle
		if collider.is_in_group("enemy"):
			collider.destroy()
			queue_free()
