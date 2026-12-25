extends Node2D

enum ArrowType { LEFT, RIGHT, UP, DOWN}

@onready var arrow: Node2D = $"."
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var arrow_icon: Array[Texture]

@export var active_size: Vector2
@export var inactive_size: Vector2

@export var despawning_total_distance: float
@export var despawning_duration: float

var is_despawning: bool
var type : ArrowType
var despawning_timer : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_despawning:
		despawning_timer += delta
		arrow.position.y -= (despawning_total_distance / despawning_duration) * delta
		arrow.scale = Vector2(active_size * (1 - (despawning_timer / despawning_duration))) 
		if despawning_timer >= despawning_duration:
			arrow.queue_free()
	
func spawn() -> void:
	sprite_2d = $Sprite2D
	var random_number:int = randi_range(0, ArrowType.size()-1)
	type = random_number
	sprite_2d.texture = arrow_icon[random_number]

func handle_input() -> int:
	if  Input.is_action_just_pressed("Left"): 
		if type == ArrowType.LEFT:
			return 1
		else:
			return 2
	if  Input.is_action_just_pressed("Right"):
			if type == ArrowType.RIGHT:
				return 1
			else:
				return 2
	if  Input.is_action_just_pressed("Up"):
			if type == ArrowType.UP:
				return 1
			else:
				return 2	
	if  Input.is_action_just_pressed("Down"):
			if type == ArrowType.DOWN:
				return 1
			else:
				return 2
	return 0

func despawn() -> void:
	is_despawning = true
