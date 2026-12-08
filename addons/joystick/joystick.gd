@tool
extends Control

var direcao = Vector2.ZERO
var apertando = false



 
func _draw():
	draw_circle(Vector2(75, 75), 60, Color(0, 0, 0, 0.3))
	draw_circle(Vector2(75, 75) + direcao * 40, 25, Color(1, 1, 1))

func _gui_input(event):
	if event is InputEventScreenTouch or event is InputEventMouseButton:
		if event.pressed:
			apertando = true
		else:
			apertando = false
			direcao = Vector2.ZERO
			queue_redraw()
	if event is InputEventScreenDrag or event is InputEventMouseMotion:
		if apertando:
			var centro = Vector2(75, 75)
			var diff = event.position - centro
			if diff.length() > 40:
				diff = diff.normalized() * 40
			direcao = diff / 40.0
			queue_redraw()
