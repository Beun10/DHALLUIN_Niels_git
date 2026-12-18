extends Node

@export var difficulties: Array[DifficultyLevel]
@onready var difficulty_description: Label = $DifficultyDescription
@onready var difficulty_button: Button = $DifficultyButton

var difficulty_index: int = 0

func _ready():
	difficulties[difficulty_index].display_stats(difficulty_description)

func _on_difficulty_button_pressed() -> void:
	difficulty_index += 1
	if difficulty_index >= difficulties.size():
		difficulty_index = 0
	difficulties[difficulty_index].display_stats(difficulty_description)

func hide_difficulty_settings() -> void:
	difficulty_description.text = ""
	difficulty_button.visible = false

func show_difficulty_settings() -> void:
	difficulties[difficulty_index].display_stats(difficulty_description)
	difficulty_button.visible = true
