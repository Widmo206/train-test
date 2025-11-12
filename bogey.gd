extends PathFollow3D


var Parent: PathFollow3D
var offset: float


func _ready() -> void:
	Parent = get_node("..")
	

func _physics_process(delta: float) -> void:
	progress += Parent.progress + offset
	
