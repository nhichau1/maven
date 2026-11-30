extends PanelContainer
class_name PauseMenu

@onready var continue_button: Button = $VBox/ContinueButton
@onready var quit_button: Button = $VBox/QuitButton

func _ready() -> void:
	continue_button.pressed.connect(on_continue_pressed)
	quit_button.pressed.connect(on_quit_pressed)
	hide() # Start hidden.

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_pause"):
		visible = not get_tree().paused
		get_tree().paused = visible

func on_continue_pressed():
	get_tree().paused = false
	hide()

func on_quit_pressed():
	get_tree().quit()
