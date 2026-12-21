extends CanvasLayer


func update_score_board(scores: Dictionary[String, int]) -> void:
	var player_one = scores.player1
	var player_two = scores.player2
	$player_1_score.text = str(player_one)
	$player_2_score.text = str(player_two)
