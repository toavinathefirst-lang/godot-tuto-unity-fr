extends Node
@export var mob_scene :PackedScene
var score 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#new_game()
func game_over() -> void:
	$scoreTimer.stop()
	$mobTimer.stop()
	$Hud.show_game_over()
	
func new_game():
	
	score=0
	$player.start($startPosition.position)
	$startTimer.start()
	$Hud.update_score(score)
	$Hud.show_message("GET READY")


func _on_start_timer_timeout() -> void:
	$mobTimer.start()
	$scoreTimer.start()
	
func _on_score_timer_timeout() -> void:
	score+=1
	$Hud.update_score(score)

func _on_mob_timer_timeout() -> void:
	var mob = mob_scene.instantiate()
	var mob_spawn_location = get_node("mobPath/mobSpawnLocation")
	mob_spawn_location.progress_ratio = randf() 

	var direction = mob_spawn_location.rotation +PI/2
	
	mob.position = mob_spawn_location.position
	var velocity = Vector2(randf_range(150.0,250.0),0)
	mob.linear_velocity = velocity.rotated(direction)
	
	add_child(mob)
