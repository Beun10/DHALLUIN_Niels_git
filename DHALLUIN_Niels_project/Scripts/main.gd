extends Node
 
@onready var button: Button = $CanvasLayer/Button
@onready var timer_label: Label = $CanvasLayer/TimerLabel
@onready var timer: Timer = $CanvasLayer/Timer
@onready var score_label: Label = $CanvasLayer/ScoreLabel
@onready var difficulty_manager: Node = $CanvasLayer/DifficultyManager
@onready var arrow_manager: Node = $ArrowManager
@onready var timer_bar: TextureProgressBar = $CanvasLayer/TimerBar


var is_game_starting: bool = false
var is_game_ongoing: bool = false

@export var max_time: float
var current_time: float
@export var arrow_bonus_time: float

var difficulty: DifficultyLevel

var score: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer_bar.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_game_starting:
		timer_label.text = str(int(timer.time_left))
	if is_game_ongoing:
		current_time -= delta
		timer_label.text = "{0}/{1}".format([str(snapped(current_time, 0.1)), str(snapped(max_time, 0.1))])
		timer_bar.value = current_time / max_time
		if current_time <= 0:
			end_game()

func start_game():
	is_game_starting = false
	is_game_ongoing = true
	difficulty = difficulty_manager.difficulties[difficulty_manager.difficulty_index]
	current_time = difficulty.initial_time
	max_time = difficulty.initial_time
	timer_bar.visible = true
	for i in range(0, 6):
		arrow_manager.add_arrow()

func update_score_and_time():
	max_time -= max_time*difficulty.arrow_max_time_reduction
	current_time = clampf(current_time+difficulty.arrow_time_bonus*max_time, 0, max_time)
	score += 1
	score_label.text = str(score)

func wrong_input():
	current_time -= difficulty.wrong_input_time_reduction

func end_game():
	arrow_manager.end_game()
	timer_label.text = ""
	is_game_ongoing = false
	button.visible = true
	timer_bar.visible = false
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
