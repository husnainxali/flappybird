extends CharacterBody2D


const Gravity : int = 1000

const Max_val : int = 600

var Flap_speed = -600

var Flying: bool = false

var Falling : bool = false

var start_pos = Vector2(100,400)

func _ready() :
	reset()
func reset():
	Falling = false
	Flying = false
	position=start_pos
	set_rotation(0)

func _physics_process(delta):
	if Flying or Falling :
		velocity.y += Gravity * delta
		if velocity.y > Max_val:
			velocity.y = Max_val
		if Flying:
				set_rotation(deg_to_rad(velocity.y * 0.05))
				%AnimatedSprite2D.play()
		elif Falling:
			set_rotation(PI/2)
			%AnimatedSprite2D.stop()
		move_and_collide(velocity * delta)
	else:
		%AnimatedSprite2D.stop()
		
func flap():
		velocity.y = Flap_speed
