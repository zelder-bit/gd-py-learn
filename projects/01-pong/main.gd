extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$left_goal.goal_scored.connect(_on_goal_scored)
	$right_goal.goal_scored.connect(_on_goal_scored)

func _on_goal_scored(which_goal: String) -> void:
	print('This is the ' + which_goal + ' goal!')
	$Ball.respawn_ball()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
