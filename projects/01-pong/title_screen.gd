extends CanvasLayer
@export var overlay: Control
signal menu_button_pressed(play_or_no: String)

@onready var start_button : Button = $Start
@onready var quit_button : Button = $Quit

func _on_menu_button_pressed(play_or_quit) -> void:
	match play_or_quit:
		"start_button":
			
	pass


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.menu_button_pressed.connect(_on_menu_button_pressed)
	quit_button.menu_button_pressed.connect(_on_menu_button_pressed)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (start_button.pressed):
		menu_button_pressed.emit("start_button")
	elif (quit_button.pressed):
		menu_button_pressed.emit("quit_button")
		
