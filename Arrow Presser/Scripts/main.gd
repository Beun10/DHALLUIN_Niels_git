extends Node
 
@export var arrow: PackedScene
var arrow_list: Array = []
@export var initial_arrow_position: Vector2
@export var arrow_position_offset: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(0, 10):
		add_arrow()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if arrow_list[0].handle_input():
		print(true)

func add_arrow() -> void:
	var new_arrow: Node = arrow.instantiate()
	arrow_list.append(new_arrow)
	new_arrow.position = initial_arrow_position + arrow_position_offset * arrow_list.find(new_arrow)
	new_arrow.spawn()
	add_child(new_arrow)
