extends Node2D

@onready var bgm = $BGM
@onready var start_button = $StartButton
@onready var exit_button = $ExitButton

func _ready():
	if not bgm.playing:
		bgm.volume_db = -6.0
		bgm.play()

	start_button.pressed.connect(_on_start_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

func _on_start_pressed():
	get_tree().change_scene_to_file("res://prolog.tscn") # ganti dengan scene kamu

func _on_exit_pressed():
	get_tree().quit()
