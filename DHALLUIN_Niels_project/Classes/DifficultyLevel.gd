class_name DifficultyLevel
extends Resource

@export var difficulty_name: String
@export var initial_time:float
@export var arrow_time_bonus:float
@export var arrow_max_time_reduction:float
@export var wrong_input_time_reduction:float

func display_stats(label:Label):
	label.text = "{3}\nInitial time: {0}
	Arrow bonus time: {1}%
	Arrow max time reduction: {2}%
	Wrong input time reduction: {4}".format(
		[initial_time, str(arrow_time_bonus*100), 
		str(arrow_max_time_reduction*100), difficulty_name, 
		wrong_input_time_reduction])
