extends CharacterBody2D
signal ball_in_play(in_play: bool)

@export_range(50,4000) var speed := 200.0
@export_range(15, 75, 5) var max_angle := 60.0
@export_range(100, 4000, 50) var max_speed := 600.0
@export_range(10, 100, 5) var speed_increase := 50.0

var initial_speed : float
var ball_collision : KinematicCollision2D
var ball_velocity : Vector2
var number_of_bounces = {
	"paddle_hit" : 0,
	"wall_hit" : 0,
	"total" : 0
}
var ball_direction : Vector2
var hit_history = []

func get_left_or_right_paddle() -> String:
	if (self.position.x < (get_viewport_rect().size.x / 2)):
		return "left"
	else:
		return "right"

func respawn_ball(server: String) -> void:
	set_global_position(Vector2(970.0,447.0))
	speed = initial_speed
	
	if (server == 'random'):
		var left_or_right = randi_range(0,1)
		if left_or_right == 0:
			ball_direction = Vector2.from_angle(deg_to_rad(randf_range(125, 235)))
		else:
			ball_direction = Vector2.from_angle(deg_to_rad(randf_range(-55, 55)))
	elif (server == 'left'):
		ball_velocity = Vector2(0,0)
		await get_tree().create_timer(1.0).timeout
		ball_direction = Vector2.from_angle(deg_to_rad(randf_range(125, 235)))
	elif (server == 'right'):
		ball_velocity = Vector2(0,0)
		await get_tree().create_timer(1.0).timeout
		ball_direction = Vector2.from_angle(deg_to_rad(randf_range(-55, 55)))
		
	ball_velocity = ball_direction * initial_speed
	ball_in_play.emit(true)
	


func _ready() -> void:
	initial_speed = speed
	respawn_ball('random')
	print("This initial Vector2 of ball_velocity is " + str(ball_velocity))
	print("Initial Angle is: " + str(rad_to_deg(ball_direction.angle())))

func _physics_process(delta: float) -> void:
	ball_collision = move_and_collide(ball_velocity * delta)
	if ball_collision:
		var ball_collider = ball_collision.get_collider()
		if (ball_collider.is_in_group("paddle")):
			
			var paddle_length = ball_collider.paddle_Size
			var ball_position = self.position.y
			var paddle_position = ball_collider.position.y
			var left_or_right = get_left_or_right_paddle()
			var last_hit := ""
			if (hit_history.size() >= 1):
				last_hit = hit_history[(hit_history.size() - 1)]
				
			var hit_offset = (ball_position - paddle_position) / (paddle_length / 2)
			hit_offset = clampf(hit_offset,-1,1)
			
			var top_hit : bool
			var bottom_hit : bool
			
			if ((ball_position + ($ball_shape.size.y / 2)) < (paddle_position - (paddle_length / 2))):
				top_hit = true
			elif ((ball_position - ($ball_shape.size.y / 2)) > (paddle_position + (paddle_length / 2))):
				bottom_hit = true
			
			
			if (left_or_right == "left" && (top_hit == true || bottom_hit == true)):
				if (last_hit != "left" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("left")
				if (top_hit == true):
					ball_direction = (Vector2.from_angle(deg_to_rad(-max_angle)))
					print("This is from TOP HIT")
				else:
					ball_direction = (Vector2.from_angle(deg_to_rad(max_angle)))
			elif (left_or_right == "left" && ball_velocity.x < 0):
				if (last_hit != "left" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("left")
				ball_direction = (Vector2.from_angle(deg_to_rad(max_angle * hit_offset)))
			elif (left_or_right == "left" && ball_velocity.x > 0):
				if (last_hit != "left" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("left")
				ball_direction = (Vector2.from_angle(deg_to_rad(max_angle * hit_offset)))
				ball_direction.x = ball_direction.x * (-1)
			elif (left_or_right == "right" && (top_hit == true || bottom_hit == true)):
				if (last_hit != "right" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("right")
				if (top_hit == true):
					ball_direction = (Vector2.from_angle(deg_to_rad(max_angle)))
				else:
					ball_direction = (Vector2.from_angle(deg_to_rad(max_angle)))
					ball_direction.x = ball_direction.x * (-1)
			elif (left_or_right == "right" && ball_velocity.x > 0):
				if (last_hit != "right" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("right")
				ball_direction = (Vector2.from_angle(deg_to_rad(max_angle * hit_offset)))
				ball_direction.x = ball_direction.x * (-1)
			elif (left_or_right == "right" && ball_velocity.x < 0):
				if (last_hit != "right" && speed < max_speed):
					speed += speed_increase
					speed = minf(speed, max_speed)
				hit_history.append("right")
				ball_direction = (Vector2.from_angle(deg_to_rad(max_angle * hit_offset)))
			
			ball_velocity = ball_direction * speed
			print("New speed: " + str(speed))
			number_of_bounces.paddle_hit = number_of_bounces.paddle_hit + 1
			number_of_bounces.total = number_of_bounces.total + 1
			
		#wall hit
		else:
			number_of_bounces.wall_hit = number_of_bounces.wall_hit + 1
			number_of_bounces.total	= number_of_bounces.total + 1
			ball_velocity = ball_velocity.bounce(ball_collision.get_normal())
		
		# print / debug shit
		# print("This is the ball_collider variable: " + str(ball_collider))
		print("Counter: Paddle # " + str(number_of_bounces.paddle_hit) + 
			" Wall # " + str(number_of_bounces.wall_hit) + 
			" Total # " + str(number_of_bounces.total))
