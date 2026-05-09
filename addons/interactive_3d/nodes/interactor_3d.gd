extends Node
class_name Interactor3D

signal mouse_entered(interactor: Interactor3D)
signal mouse_exited(interactor: Interactor3D)
signal mouse_pressed(button: int, interactor: Interactor3D)
signal mouse_left_pressed(interactor: Interactor3D)
signal mouse_right_pressed(interactor: Interactor3D)
signal mouse_middle_pressed(interactor: Interactor3D)
signal mouse_released(button: int, interactor: Interactor3D)
signal mouse_left_released(interactor: Interactor3D)
signal mouse_right_released(interactor: Interactor3D)
signal mouse_middle_released(interactor: Interactor3D)
signal mouse_clicked(button: int, interactor: Interactor3D)
signal mouse_left_clicked(interactor: Interactor3D)
signal mouse_right_clicked(interactor: Interactor3D)
signal mouse_middle_clicked(interactor: Interactor3D)
signal mouse_wheel_up(interactor: Interactor3D)
signal mouse_wheel_down(interactor: Interactor3D)

@export var collision_object: CollisionObject3D
@export var action: String
@export var cursor: Input.CursorShape
@export var extra_data: Variant
@export var tags: PackedStringArray

var is_hovered: bool = false
var is_pressed: bool = false

func _ready():
	if not is_instance_valid(collision_object):
		collision_object = _find_collision_object()
	
	if not collision_object:
		push_error("Unable to find a valid CollisionObject3D or its derived node")
		return

	collision_object.input_ray_pickable = true
	collision_object.mouse_entered.connect(_on_mouse_entered)
	collision_object.mouse_exited.connect(_on_mouse_exited)
	collision_object.input_event.connect(_on_input_event)

func _find_collision_object() -> CollisionObject3D:
	for child in get_children():
		if child is CollisionObject3D:
			return child
			
	var parent = get_parent()
	if parent is CollisionObject3D:
		return parent

	if parent:
		for child in parent.get_children():
			if child is CollisionObject3D and child != self:
				return child

	return null

func _on_mouse_entered():
	is_hovered = true
	if cursor != Input.CURSOR_ARROW:
		Input.set_default_cursor_shape(cursor)
	mouse_entered.emit(self)
	Interactive3D.mouse_entered.emit(self)

func _on_mouse_exited():
	if is_hovered:
		is_hovered = false
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		if is_pressed:
			_release(MOUSE_BUTTON_LEFT)
		mouse_exited.emit(self)
		Interactive3D.mouse_exited.emit(self)

func _on_input_event(_camera: Camera3D, event: InputEvent, _position: Vector3, _normal: Vector3, _shape_idx: int):
	if event is InputEventMouseButton:
		if event.pressed:
			_press(event.button_index)
		else:
			_release(event.button_index)

func _press(button: int):
	is_pressed = true
	if button == MOUSE_BUTTON_LEFT:
		mouse_left_pressed.emit(self)
		Interactive3D.mouse_left_pressed.emit(self)
	elif button == MOUSE_BUTTON_RIGHT:
		mouse_right_pressed.emit(self)
		Interactive3D.mouse_right_pressed.emit(self)
	elif button == MOUSE_BUTTON_MIDDLE:
		mouse_middle_pressed.emit(self)
		Interactive3D.mouse_middle_pressed.emit(self)
	mouse_pressed.emit(button, self)
	Interactive3D.mouse_pressed.emit(button, self)

func _release(button: int):
	if is_pressed:
		is_pressed = false
		if button == MOUSE_BUTTON_LEFT:
			mouse_left_released.emit(self)
			Interactive3D.mouse_left_released.emit(self)
		elif button == MOUSE_BUTTON_RIGHT:
			mouse_right_released.emit(self)
			Interactive3D.mouse_right_released.emit(self)
		elif button == MOUSE_BUTTON_MIDDLE:
			mouse_middle_released.emit(self)
			Interactive3D.mouse_middle_released.emit(self)
		mouse_released.emit(button, self)
		Interactive3D.mouse_released.emit(button, self)
		if is_hovered:
			if button == MOUSE_BUTTON_LEFT:
				mouse_left_clicked.emit(self)
				Interactive3D.mouse_left_clicked.emit(self)
			elif button == MOUSE_BUTTON_RIGHT:
				mouse_right_clicked.emit(self)
				Interactive3D.mouse_right_clicked.emit(self)
			elif button == MOUSE_BUTTON_MIDDLE:
				mouse_middle_clicked.emit(self)
				Interactive3D.mouse_middle_clicked.emit(self)
			elif button == MOUSE_BUTTON_WHEEL_UP:
				mouse_wheel_up.emit(self)
				Interactive3D.mouse_wheel_up.emit(self)
			elif button == MOUSE_BUTTON_WHEEL_DOWN:
				mouse_wheel_down.emit(self)
				Interactive3D.mouse_wheel_down.emit(self)
			mouse_clicked.emit(button, self)
			Interactive3D.mouse_clicked.emit(button, self)

func _exit_tree():
	if is_instance_valid(collision_object):
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		if collision_object.mouse_entered.is_connected(_on_mouse_entered):
			collision_object.mouse_entered.disconnect(_on_mouse_entered)
		if collision_object.mouse_exited.is_connected(_on_mouse_exited):
			collision_object.mouse_exited.disconnect(_on_mouse_exited)
		if collision_object.input_event.is_connected(_on_input_event):
			collision_object.input_event.disconnect(_on_input_event)
