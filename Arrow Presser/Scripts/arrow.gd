extends Node2D

enum arrow_type { LEFT, RIGHT, UP, DOWN}

@export var arrow_text: Array[String]

@onready var label: Label = $Label
var type : arrow_type

@export var active_size: Vector2
@export var inactive_size: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func spawn() -> void:
	label = $Label
	var random_number:int = randi_range(0, arrow_type.size()-1)
	type = random_number
	label.text = arrow_text[random_number]

func handle_input() -> bool:
	if  Input.is_action_just_pressed("Left") && type == arrow_type.LEFT:
		return true
	if  Input.is_action_just_pressed("Right") && type == arrow_type.RIGHT:
		return true
	if  Input.is_action_just_pressed("Up") && type == arrow_type.UP:
		return true	
	if  Input.is_action_just_pressed("Down") && type == arrow_type.DOWN:
		return true
	return false
