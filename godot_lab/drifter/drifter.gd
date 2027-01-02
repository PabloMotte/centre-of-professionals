extends Sprite2D

signal bounced(count: int)
signal speed_changed(new_speed: float)
signal frozen()
signal unfrozen()

@export var style: DrifterStyle
@export var speed := 200.0:
	set(value):
		speed = value
		speed_changed.emit(speed)
var old_speed := 0.0

var direction := Vector2(1, 1).normalized()
var bounces := 0

@onready var speedo: Label = $Speedo

func _ready() -> void:
	if style:
		modulate = style.colour
		scale = Vector2.ONE * style.size
		speed = style.speed
	speed_changed.connect(_on_speed_changed)
	_on_speed_changed(speed)
	
func _on_speed_changed(new_speed: float) -> void:
	speedo.text = "%d px/s" % new_speed

func _process(delta: float) -> void:
	position += direction * speed * delta
	var screen := get_viewport_rect().size
	if position.x < 0.0 or position.x > screen.x:
		direction.x = -direction.x
		position.x = clampf(position.x, 0.0, screen.x)
		bounces += 1
		bounced.emit(bounces)
	if position.y < 0.0 or position.y > screen.y:
		direction.y = -direction.y
		position.y = clampf(position.y, 0.0, screen.y)
		bounces += 1
		bounced.emit(bounces)

func freeze() -> void:
	if old_speed != 0.0:
		speed = old_speed
		old_speed = 0.0
		unfrozen.emit()
	else:
		old_speed = speed
		speed = 0.0
		frozen.emit()
		
