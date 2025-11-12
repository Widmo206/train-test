extends PathFollow3D


var Bogey = preload("res://bogey.tscn")


@export var Speed = 20.0
@export var bogey_offset = 5.0

var bogey_front: PathFollow3D
var bogey_back: PathFollow3D


func _ready() -> void:
	bogey_front = Bogey.instantiate()
	bogey_front.offset = bogey_offset
	add_child(bogey_front)
	
	bogey_back = Bogey.instantiate()
	bogey_back.offset = -bogey_offset
	add_child(bogey_back)
	

func _physics_process(delta: float) -> void:
	var input_direction = Input.get_axis("backwards", "forwards")
	
	progress += input_direction * Speed * delta
	
