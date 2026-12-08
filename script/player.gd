extends Area2D
signal  hit
@export var speed = 400
var SCREEN_SIZE


func _ready() -> void:
	SCREEN_SIZE = get_viewport_rect().size
	hide()
func _physics_process(delta: float) -> void:
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x+=1
	elif Input.is_action_pressed("move_left"):
		velocity.x-=1
	elif  Input.is_action_pressed("move_down"):
		velocity.y+=1
	elif Input.is_action_pressed("move_up"):
		velocity.y-=1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		if velocity.x !=0:
			$AnimatedSprite2D.play("walk")
			$AnimatedSprite2D.flip_h = velocity.x <0
		elif velocity.y !=0:
			$AnimatedSprite2D.play("up")
			
		
	else:
		$AnimatedSprite2D.stop()
		
	position+= velocity*delta
	position = position.clamp(Vector2.ZERO,SCREEN_SIZE)


func _on_body_entered(body: Node2D) -> void:
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled",true)
func start(pos):
	position=pos
	show()
	$CollisionShape2D.disabled = false
	
