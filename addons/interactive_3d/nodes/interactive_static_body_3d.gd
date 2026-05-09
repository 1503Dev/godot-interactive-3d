extends StaticBody3D
class_name InteractiveStaticBody3D

signal mouse_entered_custom(interactor: InteractiveStaticBody3D)
signal mouse_exited_custom(interactor: InteractiveStaticBody3D)
signal mouse_pressed(button: int, interactor: InteractiveStaticBody3D)
signal mouse_left_pressed(interactor: InteractiveStaticBody3D)
signal mouse_right_pressed(interactor: InteractiveStaticBody3D)
signal mouse_middle_pressed(interactor: InteractiveStaticBody3D)
signal mouse_released(button: int, interactor: InteractiveStaticBody3D)
signal mouse_left_released(interactor: InteractiveStaticBody3D)
signal mouse_right_released(interactor: InteractiveStaticBody3D)
signal mouse_middle_released(interactor: InteractiveStaticBody3D)
signal mouse_clicked(button: int, interactor: InteractiveStaticBody3D)
signal mouse_left_clicked(interactor: InteractiveStaticBody3D)
signal mouse_right_clicked(interactor: InteractiveStaticBody3D)
signal mouse_middle_clicked(interactor: InteractiveStaticBody3D)
signal mouse_wheel_up(interactor: InteractiveStaticBody3D)
signal mouse_wheel_down(interactor: InteractiveStaticBody3D)

@export var action: String
@export var cursor: Input.CursorShape
@export var extra_data: Variant
@export var tags: PackedStringArray

var is_hovered: bool = false
var is_pressed: bool = false

func _ready():
	input_ray_pickable = true
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	input_event.connect(_on_input_event)

func _on_mouse_entered():
	is_hovered = true
	if cursor != Input.CURSOR_ARROW:
		Input.set_default_cursor_shape(cursor)
	mouse_entered_custom.emit(self)
	Interactive3D.mouse_entered.emit(self)

func _on_mouse_exited():
	if is_hovered:
		is_hovered = false
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		if is_pressed:
			_release(MOUSE_BUTTON_LEFT)
		mouse_exited_custom.emit(self)
		Interactive3D.mouse_exited.emit(self)

func _on_input_event(_camera: Camera3D, event: InputEvent, _position: Vector3, _normal: Vector3, _shape_idx: int):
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
