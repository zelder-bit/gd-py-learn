extends CanvasLayer
@export var overlay: Control
signal main_notification(play_or_quit: String)

@onready var play_again : Button = $play_again
@onready var quit_button : Button = $quit_button

func display_winner(name: String) -> void:
	$Winner.text = "Winner: " + name

func _on_play_again_pressed() -> void:
	main_notification.emit("play_again")
		
func _on_quit_button_pressed() -> void:
	main_notification.emit("quit_button")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_again.pressed.connect(_on_play_again_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)
