extends Node2D
signal player_scored(whole_scoreboard: Dictionary)

var score_board: Dictionary[String, int] = {
	'player1' : 0,
	'player2' : 0
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$left_goal.goal_made.connect(_on_goal_made)
	$right_goal.goal_made.connect(_on_goal_made)

func _on_goal_made(which_goal: String) -> void:
	if (which_goal == 'right'):
		score_board.player1 += 1
	else:
		score_board.player2 += 1
	player_scored.emit(score_board.duplicate())
	print('This is the ' + which_goal + ' goal!')
	print(score_board)
	$Ball.respawn_ball()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
