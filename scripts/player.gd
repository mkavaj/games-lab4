extends CharacterBody3D

const IDLE := &"Idle"
const WALK := &"Walking_A"
const RUN := &"Running_A"
const JUMP := &"Jump_Full_Short"

@export var walk_speed: float = 4.5
@export var sprint_speed: float = 7.0
@export var jump_speed: float = 5.0

@onready var spawn: Vector3 = global_position
@onready var visual: Node3D = $Visual
@onready var animations: AnimationPlayer = $Visual/Rogue/AnimationPlayer
@onready var camera_rig: Node3D = $CameraRig

func _ready() -> void:
	for clip in [IDLE, WALK, RUN]:
		animations.get_animation(clip).loop_mode = Animation.LOOP_LINEAR
	animations.play(IDLE)

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("reset_player") or global_position.y < -5.0:
		global_position = spawn
		velocity = Vector3.ZERO

	if not is_on_floor():
		velocity += get_gravity() * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed

	var movement := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var sprinting := Input.is_action_pressed("sprint")
	var speed := sprint_speed if sprinting else walk_speed
	velocity.x = move_toward(velocity.x, movement.x * speed, 30.0 * delta)
	velocity.z = move_toward(velocity.z, movement.y * speed, 30.0 * delta)

	if movement.length_squared() > 0.01:
		visual.rotation.y = lerp_angle(visual.rotation.y, atan2(movement.x, movement.y), 12.0 * delta)

	move_and_slide()
	# The rig follows across the clearing without bobbing when the keeper jumps.
	camera_rig.global_position.y = spawn.y
	_update_animation(sprinting)

func _update_animation(sprinting: bool) -> void:
	var clip := IDLE
	if not is_on_floor():
		clip = JUMP
	elif get_real_velocity().slide(Vector3.UP).length_squared() > 0.1:
		clip = RUN if sprinting else WALK

	if animations.assigned_animation != clip:
		animations.play(clip, 0.12)
