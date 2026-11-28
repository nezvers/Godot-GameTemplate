@tool
extends EditorPlugin

const MANAGER_PANEL = preload("res://addons/resource_manager/scenes/manager_panel.tscn")

var manager_dock:EditorDock
var manager_panel:ResourceManagerPanel

func _enter_tree() -> void:
	manager_panel = MANAGER_PANEL.instantiate()
	manager_panel.is_tool = true
	
	manager_dock = EditorDock.new()
	manager_dock.title = "Resource Manager"
	manager_dock.default_slot = EditorDock.DOCK_SLOT_LEFT_UR
	manager_dock.add_child(manager_panel)
	
	add_dock(manager_dock)


func _exit_tree() -> void:
	remove_dock(manager_dock)
	manager_dock.queue_free()
