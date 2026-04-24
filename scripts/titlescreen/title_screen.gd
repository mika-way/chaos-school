extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func start_just_pressed():
	get_tree().change_scene_to_file("res://scenes/characters/player/player.tscn") # Player scene nur als Platzhalter

func cancel_just_pressed():
	get_tree().quit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
