extends CharacterBody2D


@export_range(50,4000) var speed := 200.0


var ball_collision : KinematicCollision2D
var ball_velocity : Vector2
var number_of_bounces = {
	"paddle_hit" : 0,
	"wall_hit" : 0,
	"total" : 0
}
var ball_direction : Vector2
var paddle_consecutive := 0
var hit_history = []

func get_paddle_angle(Object) -> void:
	pass

func get_left_or_right_paddle() -> String:
	if (self.position.x < (get_viewport_rect().size.x / 2)):
		return "left"
	else:
		return "right"

func _ready() -> void:
	var left_or_right = randi_range(0,1)
	if left_or_right == 0:
		ball_direction = Vector2.from_angle(deg_to_rad(randf_range(125, 235)))
	else:
		ball_direction = Vector2.from_angle(deg_to_rad(randf_range(-55, 55)))
	ball_velocity = ball_direction * speed
	print("This initial Vector2 of ball_velocity is " + str(ball_velocity))
	print("Initial Angle is: " + str(rad_to_deg(ball_direction.angle())))
	
	

func _physics_process(delta: float) -> void:
	ball_collision = move_and_collide(ball_velocity * delta)
	if ball_collision:
		var ball_collider = ball_collision.get_collider()
		if (ball_collider.is_in_group("paddle")):
			paddle_consecutive += 1
			
			var paddle_length = ball_collider.paddle_Size
			var paddle_width = ball_collider.size().x
			var ball_position = self.position.y
			var paddle_position = ball_collider.position.y
			var top_section_limit = paddle_position - ((paddle_length / 2) * 0.25)
			var bottom_section_limit = paddle_position + ((paddle_length / 2) * 0.25)
			var left_or_right = get_left_or_right_paddle()
			var last_hit := ""
			if (hit_history.size() > 1):
				last_hit = hit_history[(hit_history.size() - 1)]
			
			
			#left paddle
			if ((ball_position < top_section_limit) && left_or_right == "left"):
				ball_direction = Vector2.from_angle(deg_to_rad(-45))
				if (last_hit != "left" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("left")
			elif ((ball_position > bottom_section_limit) && left_or_right == "left"):
				ball_direction = Vector2.from_angle(deg_to_rad(45))
				if (last_hit != "left" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("left")
			elif (left_or_right == "left"):
				ball_direction = ball_collision.get_normal()
				if (last_hit != "left" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("left")
			#right paddle
			elif ((ball_position < top_section_limit) && left_or_right == "right"):
				ball_direction = Vector2.from_angle(deg_to_rad(-135))
				if (last_hit != "right" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("right")
			elif ((ball_position > bottom_section_limit) && left_or_right == "right"):
				ball_direction = Vector2.from_angle(deg_to_rad(135))
				if (last_hit != "right" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("right")
			#right middle
			else:
				ball_direction = ball_collision.get_normal()
				if (last_hit != "right" && speed < 600):
					speed += 50
				ball_velocity = ball_direction * speed
				hit_history.append("right")
				
			print("This is the paddle size " + str(paddle_length))
			number_of_bounces.paddle_hit = number_of_bounces.paddle_hit + 1
			number_of_bounces.total = number_of_bounces.total + 1
		#wall hit
		else:
			number_of_bounces.wall_hit = number_of_bounces.wall_hit + 1
			number_of_bounces.total	= number_of_bounces.total + 1
			ball_velocity = ball_velocity.bounce(ball_collision.get_normal())
			
		#keep velocity on bounce:
		# ball_velocity = ball_velocity.bounce(ball_collision.get_normal())
		
		#print / debug shit
		print("This is the ball_collider variable: " + str(ball_collider))
		print("Counter: Paddle # " + str(number_of_bounces.paddle_hit) + 
			" Wall # " + str(number_of_bounces.wall_hit) + 
			" Total # " + str(number_of_bounces.total))
		
	
