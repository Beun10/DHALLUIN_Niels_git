extends Node
 
@export var arrow: PackedScene
var arrow_list: Array = []
@export var initial_arrow_position: Vector2
@export var arrow_position_offset: Vector2
@onready var button: Button = $Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if arrow_list.size() > 0:
		if arrow_list[0].handle_input():
			arrow_list[0].queue_free()
			arrow_list.remove_at(0)
			add_arrow()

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

func start_game():
	button.visible = false
	for i in range(0, 6):
		add_arrow()
	

func _on_button_pressed() -> void:
	await get_tree().create_timer(2).timeout
	start_game()
