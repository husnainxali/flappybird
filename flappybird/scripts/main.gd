extends Node
@export var pipe_scene : PackedScene
var game_running : bool
var game_over : bool
var scroll
var score

const screoll_speed : int=4
var screen_size : Vector2i
var ground_height : int
var pipes: Array
const Pipe_delay : int = 100
const pipe_range : int = 200

func _ready():
	screen_size = get_window().size
	ground_height = $ground.get_node("SimpleStyle1").texture.get_height()
	new_game()

func new_game():
	#reset variables
	game_running = false
	game_over = false
	scroll = 0 
	score = 0
	$bird.reset()
	
func _input(event):
	if game_over == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if game_running == false:
					start_game()
				else:
					if $bird.Flying:
						$bird.flap()

func start_game():
	game_running = true
	$bird.Flying = true
	$bird.flap()
	$pipeTimer.start()
	
func _process(delta):
	if game_running:
		scroll += screoll_speed
		
		if scroll >= screen_size.x:
			scroll = 0 
	$ground.position.x = -scroll
	
	for pipe in pipes:
		pipe.position.x -= screoll_speed 

func _on_pipe_timer_timeout():
	generate_pipes()
	
func generate_pipes():
	var pipe = pipe_scene.instantiate()
	pipe.position.x = screen_size.x + Pipe_delay
	pipe.position.y = (screen_size.y - ground_height)/2 + randi_range(-pipe_range,pipe_range)
	pipe.hit.connect(bird_hit)
	add_child(pipe)
	pipes.append(pipe)
	
func bird_hit():
	pass
