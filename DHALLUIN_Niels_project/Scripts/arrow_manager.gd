extends Node


@onready var main: Control = $".."
@export var arrow: PackedScene
var arrow_list: Array = []
@export var initial_arrow_position: Vector2
@export var arrow_position_offset: Vector2

func _unhandled_input(event: InputEvent) -> void:
	if arrow_list.size() > 0:
		var input_pressed:int = arrow_list[0].handle_input()
		if input_pressed == 1:
			arrow_list[0].despawn()
			arrow_list.remove_at(0)
			add_arrow()
			main.update_score_and_time()
		if input_pressed == 2:
			main.wrong_input()
		if input_pressed == 0:
			pass

func add_arrow() -> void:
	var new_arrow: Node = arrow.instantiate()
	arrow_list.append(new_arrow)
	new_arrow.spawn()
	update_arrow_position()
	add_child(new_arrow)

func update_arrow_position() -> void:
	for new_arrow: Node in arrow_list:
		new_arrow.position = initial_arrow_position + arrow_position_offset * arrow_list.find(new_arrow)
		if arrow_list.find(new_arrow) == 0:
			new_arrow.scale = new_arrow.active_size
		else:
			new_arrow.scale = new_arrow.inactive_size

func end_game() -> void:
	for new_arrow: Node in arrow_list:
		new_arrow.queue_free()
	arrow_list = []
