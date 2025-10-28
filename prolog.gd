extends Node2D
var dialogue_resource = load("res://intro.dialogue")

func _ready():
	# Pastikan path-nya sesuai file dialogue lo
	DialogueManager.show_dialogue_balloon(dialogue_resource)
