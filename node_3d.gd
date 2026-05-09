extends Node3D
@onready var mesh_instance_3d: MeshInstance3D = $Node3D/MeshInstance3D

func _ready():
	Interactive3D.mouse_clicked.connect(_on_mouse_clicked)
	Interactive3D.mouse_left_clicked.connect(_on_mouse_left_clicked)
	Interactive3D.mouse_right_clicked.connect(_on_mouse_right_clicked)
	Interactive3D.mouse_middle_clicked.connect(_on_mouse_middle_clicked)
	Interactive3D.mouse_wheel_up.connect(_on_mouse_wheel_up)
	Interactive3D.mouse_wheel_down.connect(_on_mouse_wheel_down)
	Interactive3D.mouse_pressed.connect(_on_mouse_pressed)
	Interactive3D.mouse_released.connect(_on_mouse_released)
	Interactive3D.mouse_entered.connect(_on_mouse_entered)
	Interactive3D.mouse_exited.connect(_on_mouse_exited)
	Interactive3D.mouse_left_pressed.connect(_on_mouse_left_pressed)
	Interactive3D.mouse_right_pressed.connect(_on_mouse_right_pressed)
	Interactive3D.mouse_middle_pressed.connect(_on_mouse_middle_pressed)
	Interactive3D.mouse_left_released.connect(_on_mouse_left_released)
	Interactive3D.mouse_right_released.connect(_on_mouse_right_released)
	Interactive3D.mouse_middle_released.connect(_on_mouse_middle_released)

func _on_mouse_clicked(button: int, interactor: Node):
	print("Mouse clicked: ", button, ' ', interactor.action)

func _on_mouse_left_clicked(interactor: Node):
	print("Mouse left clicked: ", interactor.action)
	if (interactor.action == 'change pentahedron color'):
		if mesh_instance_3d.mesh.material.albedo_color == Color(1, 1, 1, 1):
			mesh_instance_3d.mesh.material.albedo_color = Color(0, 0, 0, 1)
		else:
			mesh_instance_3d.mesh.material.albedo_color = Color(1, 1, 1, 1)

func _on_mouse_right_clicked(interactor: Node):
	print("Mouse right clicked: ", interactor.action)

func _on_mouse_middle_clicked(interactor: Node):
	print("Mouse middle clicked: ", interactor.action)

func _on_mouse_wheel_up(interactor: Node):
	print("Mouse wheel up: ", interactor.action)
	if (interactor.action == 'change pentahedron color'):
		mesh_instance_3d.mesh.material.albedo_color.a  = min(mesh_instance_3d.mesh.material.albedo_color.a + 0.05, 1.0)
func _on_mouse_wheel_down(interactor: Node):
	print("Mouse wheel down: ", interactor.action)
	if (interactor.action == 'change pentahedron color'):
		mesh_instance_3d.mesh.material.albedo_color.a  = max(mesh_instance_3d.mesh.material.albedo_color.a - 0.05, 0.1)

func _on_mouse_pressed(button: int, interactor: Node):
	print("Mouse pressed: ", button, ' ', interactor.action)
func _on_mouse_released(button: int, interactor: Node):
	print("Mouse released: ", button, ' ', interactor.action)
func _on_mouse_entered(interactor: Node):
	print("Mouse entered: ", interactor.action)
func _on_mouse_exited(interactor: Node):
	print("Mouse exited: ", interactor.action)

func _on_mouse_left_pressed(interactor: Node):
	print("Mouse left pressed: ", interactor.action)
func _on_mouse_right_pressed(interactor: Node):
	print("Mouse right pressed: ", interactor.action)
func _on_mouse_middle_pressed(interactor: Node):
	print("Mouse middle pressed: ", interactor.action)

func _on_mouse_left_released(interactor: Node):
	print("Mouse left released: ", interactor.action)
func _on_mouse_right_released(interactor: Node):
	print("Mouse right released: ", interactor.action)
func _on_mouse_middle_released(interactor: Node):
	print("Mouse middle released: ", interactor.action)
