extends CollisionPolygon3D
class_name InteractiveCollisionPolygon3D

signal mouse_entered(interactor: InteractiveCollisionPolygon3D)
signal mouse_exited(interactor: InteractiveCollisionPolygon3D)
signal mouse_pressed(button: int, interactor: InteractiveCollisionPolygon3D)
signal mouse_left_pressed(interactor: InteractiveCollisionPolygon3D)
signal mouse_right_pressed(interactor: InteractiveCollisionPolygon3D)
signal mouse_middle_pressed(interactor: InteractiveCollisionPolygon3D)
signal mouse_released(button: int, interactor: InteractiveCollisionPolygon3D)
signal mouse_left_released(interactor: InteractiveCollisionPolygon3D)
signal mouse_right_released(interactor: InteractiveCollisionPolygon3D)
signal mouse_middle_released(interactor: InteractiveCollisionPolygon3D)
signal mouse_clicked(button: int, interactor: InteractiveCollisionPolygon3D)
signal mouse_left_clicked(interactor: InteractiveCollisionPolygon3D)
signal mouse_right_clicked(interactor: InteractiveCollisionPolygon3D)
signal mouse_middle_clicked(interactor: InteractiveCollisionPolygon3D)
signal mouse_wheel_up(interactor: InteractiveCollisionPolygon3D)
signal mouse_wheel_down(interactor: InteractiveCollisionPolygon3D)

@export var action: String
@export var cursor: Input.CursorShape
@export var extra_data: Variant
@export var tags: PackedStringArray

var is_hovered: bool = false
var is_pressed: bool = false
var _collision_owner: CollisionObject3D

func _ready():
	_collision_owner = get_parent() as CollisionObject3D
	if not _collision_owner:
		push_error("InteractiveCollisionPolygon3D must be a child of a CollisionObject3D")
		return

	_collision_owner.input_ray_pickable = true
	_collision_owner.mouse_entered.connect(_on_mouse_entered)
	_collision_owner.mouse_exited.connect(_on_mouse_exited)
	_collision_owner.input_event.connect(_on_input_event)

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

func _on_input_event(_camera: Camera3D, event: InputEvent, _position: Vector3, _normal: Vector3, shape_idx: int):
	if shape_idx != get_index():
		return

	if event is InputEventMouseButton:
		if event.pressed:
			_press(event.button_index)
		else:
			_release(event.button_index)

func _press(button: int):
	is_pressed = true
	match button:
		MOUSE_BUTTON_LEFT:
			mouse_left_pressed.emit(self)
			Interactive3D.mouse_left_pressed.emit(self)
		MOUSE_BUTTON_RIGHT:
			mouse_right_pressed.emit(self)
			Interactive3D.mouse_right_pressed.emit(self)
		MOUSE_BUTTON_MIDDLE:
			mouse_middle_pressed.emit(self)
			Interactive3D.mouse_middle_pressed.emit(self)
	mouse_pressed.emit(button, self)
	Interactive3D.mouse_pressed.emit(button, self)

func _release(button: int):
	if is_pressed:
		is_pressed = false
		match button:
			MOUSE_BUTTON_LEFT:
				mouse_left_released.emit(self)
				Interactive3D.mouse_left_released.emit(self)
			MOUSE_BUTTON_RIGHT:
				mouse_right_released.emit(self)
				Interactive3D.mouse_right_released.emit(self)
			MOUSE_BUTTON_MIDDLE:
				mouse_middle_released.emit(self)
				Interactive3D.mouse_middle_released.emit(self)
		mouse_released.emit(button, self)
		Interactive3D.mouse_released.emit(button, self)
		
		if is_hovered:
			_handle_click(button)

func _handle_click(button: int):
	match button:
		MOUSE_BUTTON_LEFT:
			mouse_left_clicked.emit(self)
			Interactive3D.mouse_left_clicked.emit(self)
		MOUSE_BUTTON_RIGHT:
			mouse_right_clicked.emit(self)
			Interactive3D.mouse_right_clicked.emit(self)
		MOUSE_BUTTON_MIDDLE:
			mouse_middle_clicked.emit(self)
			Interactive3D.mouse_middle_clicked.emit(self)
		MOUSE_BUTTON_WHEEL_UP:
			mouse_wheel_up.emit(self)
			Interactive3D.mouse_wheel_up.emit(self)
		MOUSE_BUTTON_WHEEL_DOWN:
			mouse_wheel_down.emit(self)
			Interactive3D.mouse_wheel_down.emit(self)
	mouse_clicked.emit(button, self)
	Interactive3D.mouse_clicked.emit(button, self)

func _exit_tree():
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	if is_instance_valid(_collision_owner):
		if _collision_owner.mouse_entered.is_connected(_on_mouse_entered):
			_collision_owner.mouse_entered.disconnect(_on_mouse_entered)
		if _collision_owner.mouse_exited.is_connected(_on_mouse_exited):
			_collision_owner.mouse_exited.disconnect(_on_mouse_exited)
		if _collision_owner.input_event.is_connected(_on_input_event):
			_collision_owner.input_event.disconnect(_on_input_event)