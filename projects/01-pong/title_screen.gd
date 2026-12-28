extends CanvasLayer
@export var overlay: Control
signal main_notification(play_or_quit: String)

@onready var start_button : Button = $Start
@onready var quit_button : Button = $Quit

func _on_start_button_pressed() -> void:
	main_notification.emit("start_button")
		
func _on_quit_button_pressed() -> void:
	main_notification.emit("quit_button")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	quit_button.pressed.connect(_on_quit_button_pressed)
