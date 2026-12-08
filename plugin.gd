@tool
extends EditorPlugin

func _enter_tree():
	add_custom_type("Joystick", "Control", preload("joystick.gd"), null)

func _exit_tree():
	remove_custom_type("Joystick")
