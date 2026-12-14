extends NodeState

@export var player: CharacterBody2D
@export var animated_sprite_2d: AnimatedSprite2D

var last_dir: Vector2 = Vector2.DOWN

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta: float) -> void:
	var d = GameInputEvents.movement_input()
	if d != Vector2.ZERO:
		last_dir = d

	if last_dir == Vector2.UP:
		animated_sprite_2d.play("idle_back")
	elif last_dir == Vector2.DOWN:
		animated_sprite_2d.play("idle_front")
	elif last_dir == Vector2.LEFT:
		animated_sprite_2d.play("idle_left")
	elif last_dir == Vector2.RIGHT:
		animated_sprite_2d.play("idle_right")


func _on_next_transitions() -> void:
	if GameInputEvents.is_movement_input():
		transition.emit("Walk")


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	pass
