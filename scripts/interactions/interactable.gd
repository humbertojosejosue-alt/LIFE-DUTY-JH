extends StaticBody3D
signal interacted(actor: Node)
@export var display_name := "Objeto"
@export_multiline var description := "Objeto interativo."

func interact(actor: Node) -> void:
    interacted.emit(actor)
