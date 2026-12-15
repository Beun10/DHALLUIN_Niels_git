extends Node
 
@export var arrow: PackedScene
var arrow_list: Array = []
@export var initial_arrow_position: Vector2
@export var arrow_position_offset: Vector2
@onready var button: Button = $Button
@onready var timer_label: Label = $TimerLabel
@onready var timer: Timer = $Timer
@onready var score_label: Label = $ScoreLabel
@onready var difficulty_manager: Node = $DifficultyManager

var is_game_starting: bool = false
var is_game_ongoing: bool = false

@export var max_time: float
var current_time: float
@export var arrow_bonus_time: float

var difficulty: DifficultyLevel

var score: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_game_starting:
		timer_label.text = str(int(timer.time_left))
	if is_game_ongoing:
		current_time -= delta
		timer_label.text = "{0}/{1}".format([str(snapped(current_time, 0.1)), str(snapped(max_time, 0.1))])
		if current_time <= 0:
			end_game()

func _unhandled_input(event: InputEvent) -> void:
	if arrow_list.size() > 0:
		if arrow_list[0].handle_input():
			arrow_list[0].queue_free()
			arrow_list.remove_at(0)
			add_arrow()
			max_time -= max_time*difficulty.arrow_max_time_reduction
			current_time = clampf(current_time+difficulty.arrow_time_bonus*max_time, 0, max_time)
			score += 1
			score_label.text = str(score)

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
	is_game_starting = false
	is_game_ongoing = true
	difficulty = difficulty_manager.difficulties[difficulty_manager.difficulty_index]
	current_time = difficulty.initial_time
	max_time = difficulty.initial_time
	for i in range(0, 6):
		add_arrow()
	
func end_game():
	for new_arrow: Node in arrow_list:
		new_arrow.queue_free()
	arrow_list = []
	timer_label.text = ""
	is_game_ongoing = false
	button.visible = true
	score = 0
	difficulty_manager.show_difficulty_settings()

func _on_button_pressed() -> void:
	is_game_starting = true
	button.visible = false
	score_label.text = ""
	difficulty_manager.hide_difficulty_settings()
	timer.start()
	await timer.timeout
	start_game()
