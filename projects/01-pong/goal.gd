extends Area2D
signal goal_scored(which_goal: String)

@export_enum('left','right') var goal_side: String


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	goal_scored.emit(goal_side)
