extends CharacterBody2D

# The ball's current movement direction and speed
var speed: float = 400.0
var direction: Vector2 = Vector2(0, 1) # Falling straight down
var max_bounce_angle: float = deg_to_rad(60) # 60 degrees max angle

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(direction * speed * delta)

	if collision:
		var collider = collision.get_collider()

		# Check if we hit the player's paddle
		if collider.is_in_group("bat"):
			# 1. Get the X coordinates
			var hit_point_x = collision.get_position().x
			var paddle_center_x = collider.global_position.x

			# Note: This assumes the paddle's origin is centered, and it has a RectangleShape2D
			var paddle_width = collider.get_node("CollisionShape2D").shape.size.x

			# 2 & 3. Calculate normalized offset from -1.0 to 1.0
			# Division by (paddle_width / 2.0) gives us the percentage from center
			var offset = (hit_point_x - paddle_center_x) / (paddle_width / 2.0)
			offset = clamp(offset, -1.0, 1.0) # Prevent weird bugs if it hits the corner perfectly

			# 4. Calculate the new angle
			var new_angle = offset * max_bounce_angle

			# Vector2.UP is (0, -1). Rotating it mathematically bends it left or right.
			# A negative offset (left) gives a negative angle. A positive offset (right) gives a positive angle.
			direction = Vector2.UP.rotated(new_angle)

		else:
			# If we hit a wall or a brick, do a normal realistic bounce
			direction = direction.bounce(collision.get_normal())
		if collider.has_method("destroy"):
			collider.destroy()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	get_tree().reload_current_scene()
