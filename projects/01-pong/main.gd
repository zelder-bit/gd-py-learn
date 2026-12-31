extends Node2D
signal player_scored(whole_scoreboard: Dictionary)

@export_range(3,10,1) var points_to_win := 3

var score_board: Dictionary[String, int] = {
	'player1' : 0,
	'player2' : 0
}

func pause_paddles(is_paused: bool) -> void:
	var applied_paddle_behavior = not is_paused
	$paddle_player1.set_physics_process(applied_paddle_behavior)
	$paddle_player2.set_physics_process(applied_paddle_behavior)

var last_goal : String = 'random'

enum States {
	TITLE_SCREEN,
	BALL_SERVE,
	BALL_PLAYING,
	GAME_OVER
}

func start_game() -> void:
	pass

var game_state: States

func change_state(state: States) -> void:
	print("Previous State: " + States.find_key(game_state))
	game_state = state
	print("New State: " + States.find_key(game_state))
	match state:
		States.TITLE_SCREEN:
			pause_paddles(true)
			$hud.visible = false
			$title_screen.visible = true
		States.BALL_SERVE:
			pause_paddles(false)
			$hud.visible = true
			$title_screen.visible = false
			$game_over.visible = false
			$Ball.respawn_ball(last_goal)
		States.BALL_PLAYING:
			pass
		States.GAME_OVER:
			pause_paddles(true)
			$Ball.ball_velocity = Vector2.ZERO
			$hud.visible = false
			$game_over.visible = true
			var winner = score_board.find_key(points_to_win)
			print("Winner: " + winner)
			$game_over.display_winner(winner)
		_: 
			print("Default")
	



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_state(States.TITLE_SCREEN)
	$title_screen.main_notification.connect(_on_button_pressed)
	$game_over.main_notification.connect(_on_button_pressed)
	$left_goal.goal_made.connect(_on_goal_made)
	$right_goal.goal_made.connect(_on_goal_made)
	player_scored.connect($hud.update_score_board)
	$Ball.ball_in_play.connect(_on_ball_in_play)
	# change_state(States.BALL_SERVE)
	


func _on_goal_made(which_goal: String) -> void:
	if (which_goal == 'right'):
		score_board.player1 += 1
	else:
		score_board.player2 += 1
	player_scored.emit(score_board.duplicate())
	print('This is the ' + which_goal + ' goal!')
	print(score_board)
	last_goal = which_goal
	if points_to_win in score_board.values():
		change_state(States.GAME_OVER)
	else:
		change_state(States.BALL_SERVE)

func _on_ball_in_play() -> void:
	#After a ball is served in (respawn ball) -> ball.gd emits ball_in_play(true) which causes this to change state to BALL_PLAYING
	change_state(States.BALL_PLAYING)

func _on_button_pressed(button: String) -> void:
	match button:
		"start_button":
			change_state(States.BALL_SERVE)
		"play_again":
			$paddle_player1.position = $paddle_player1.initial_location
			$paddle_player2.position = $paddle_player2.initial_location
			score_board['player1'] = 0
			score_board['player2'] = 0
			player_scored.emit(score_board.duplicate())
			change_state(States.BALL_SERVE)			
		"quit_button":
			get_tree().quit()
	pass
	 
