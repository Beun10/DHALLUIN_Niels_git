class_name DifficultyLevel
extends Resource

@export var initial_time:float
@export var arrow_time_bonus:float
@export var arrow_max_time_reduction:float


func display_stats(label:Label):
	label.text = "Initial time: {0}\n Arrow bonus time: {1}%\n Arrow max time reduction: {2}%".format([initial_time, str(arrow_time_bonus), str(arrow_max_time_reduction)])
