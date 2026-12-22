class_name DifficultyLevel
extends Resource

@export var difficulty_name: String
@export var initial_time:float
@export var arrow_time_bonus:float
@export var arrow_max_time_reduction:float
@export var wrong_input_time_reduction:float

func display_stats(label:Label):
	label.text = "{3}\nInitial time: {0}\nArrow bonus time: {1}%\nArrow max time reduction: {2}%".format([initial_time, str(arrow_time_bonus*100), str(arrow_max_time_reduction*100), difficulty_name])
