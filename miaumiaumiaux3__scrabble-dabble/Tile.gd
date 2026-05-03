extends Node2D

var draggable = false #so we don't move it if dragging elsewhere
var is_inside_dropable = false
var body_ref
var initialPos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if draggable:
		if Input.is_action_pressed("click"):
			initialPos = Vector2(180,300) #currently hardcoded, but should go back to "hand"
			#initialPos = global_position
			global_position = get_global_mouse_position() #no offset needed because we *want* the center snap
			#Global.is_dragging = true
		elif Input.is_action_just_released("click"):
			#Global.is_dragging = false
			var tween = get_tree().create_tween()
			if is_inside_dropable:
				tween.tween_property(self,"position",body_ref.position,0.2).set_ease(Tween.EASE_OUT)
			else:
				tween.tween_property(self,"global_position",initialPos,0.2).set_ease(Tween.EASE_OUT)


func _on_area_2d_mouse_entered():
	#if not Global.is_dragging:
	draggable = true
	$Sprite2D.scale = Vector2(1.1, 1.1)


func _on_area_2d_mouse_exited():
	#if not Global.is_dragging:
	draggable = false
	$Sprite2D.scale = Vector2(1, 1)


func _on_area_2d_body_entered(body:StaticBody2D):
	if body.is_in_group('dropable'):
		is_inside_dropable = true
		body.modulate = Color(Color.REBECCA_PURPLE, 1) #change color of panel, on for test purposes, but maybe useful 
		body_ref = body


func _on_area_2d_body_exited(body):
		if body.is_in_group('dropable'):
			is_inside_dropable = false
			body.modulate = Color(Color.MEDIUM_PURPLE, 0.7) #change color of panel, on for test purposes, but maybe useful
			body_ref = body

