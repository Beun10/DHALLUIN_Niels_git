extends Node
 
@export var arrow: PackedScene
var arrow_list: Array = []
@export var initial_arrow_position: Vector2
@export var arrow_position_offset: Vector2
@onready var button: Button = $Button
@onready var timer_label: Label = $TimerLabel
@onready var timer: Timer = $Timer

var is_game_starting: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_game_starting:
		timer_label.text = str(int(timer.time_left))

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
	timer_label.visible = false
	is_game_starting = false
	for i in range(0, 6):
		add_arrow()
	

func _on_button_pressed() -> void:
	is_game_starting = true
	button.visible = false
	timer.start()
	await timer.timeout
	start_game()
