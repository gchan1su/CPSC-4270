class_name DungeonPerson
extends CharacterBody3D

#used AI to fix Euler Angle gimbal lock/accumulation issue -> yaw implementation

const TILE_SIZE := 2.0
const TURN_ANGLE := 90.0

var is_moving := false  #flag to lock input for animation
var target_position := Vector3.ZERO
var target_rotation := Vector3.ZERO
var move_speed := 6.0
var rotate_speed := 10.0
#with this, rotation is just a float
var current_yaw := 0.0 #angle to be reached
var target_yaw := 0.0 #current angle

func _ready():
	global_position = PlayerStats.coordinatesInDungeon #make sure the starting position is at this location
	target_position = global_position #initialization 
	current_yaw = PlayerStats.directionPlayerIsFacing
	target_yaw = current_yaw
	rotation_degrees = Vector3(0, current_yaw, 0)

#runs every frame
func _process(delta):
	if is_moving:
		global_position = global_position.lerp(target_position, delta * move_speed) #uses linear interpolation to animate movement.delta * move_speed makes it framerate independent
		current_yaw = lerp(current_yaw, target_yaw, delta * rotate_speed)
		rotation_degrees = Vector3(0, current_yaw, 0)
		var done_moving = global_position.distance_to(target_position) < 0.01 #once close enough, thresholds to snap character to the exact desired position(lerp doesn't reach its target all the way) 
		var done_rotating = abs(current_yaw - target_yaw) < 0.1
		if done_moving and done_rotating:
			global_position = target_position
			current_yaw = target_yaw
			rotation_degrees = Vector3(0, current_yaw, 0)
			is_moving = false #unlocks input
		return #this return skips the input section while animating, therefore not allowing any movement commands mid animation
	#mapping movement commands to directions and rotations
	if Input.is_action_pressed("move_forward"):
		start_move(-transform.basis.z * TILE_SIZE)

	if Input.is_action_pressed("move_backward"):
		start_move(transform.basis.z * TILE_SIZE)

	if Input.is_action_pressed("turn_left"):
		target_yaw += TURN_ANGLE
		is_moving = true

	if Input.is_action_pressed("turn_right"):
		target_yaw -= TURN_ANGLE
		is_moving = true
#get destination through current position added with direction vector then starts anim
func start_move(offset: Vector3):
	if test_move(transform, offset): #collision interaction. if it hits another collision
			return
	target_position = global_position + offset
	is_moving = true
