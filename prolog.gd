extends Node2D

func _ready():
	# Pastikan path-nya sesuai file dialogue lo
	DialogueManager.show_dialogue("res://dialogues/intro.dialogue")
