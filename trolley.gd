extends PathFollow3D


@export var Speed = 20.0


func _ready() -> void:
	pass
	

func _physics_process(delta: float) -> void:
	var input_direction = Input.get_axis("backwards", "forwards")
	
	progress += input_direction * Speed * delta
	
