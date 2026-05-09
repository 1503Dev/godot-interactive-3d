@tool
extends EditorPlugin


func _enable_plugin() -> void:
	add_autoload_singleton("Interactive3D", 'res://addons/interactive_3d/interactive_3d_singleton.gd')
	pass


func _disable_plugin() -> void:
	remove_autoload_singleton("Interactive3D")
	pass


func _enter_tree() -> void:
	add_autoload_singleton("Interactive3D", 'res://addons/interactive_3d/interactive_3d_singleton.gd')
	pass


func _exit_tree() -> void:
	remove_autoload_singleton("Interactive3D")
	pass
