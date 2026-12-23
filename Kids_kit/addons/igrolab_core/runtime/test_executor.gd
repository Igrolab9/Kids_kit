# addons/igrolab_core/runtime/test_executor.gd
class_name TestExecutor
extends RefCounted

# ✅ ИСПРАВЛЕНО: убрано "implements INodeExecutor"
# Контракт соблюдается наличием методов execute() и interrupt() с правильными сигнатурами

func execute(node_data: Resource) -> bool:
	if not node_data is KidNodeData:
		push_error("TestExecutor: ожидается KidNodeData!")
		return false
	
	print("[TestExecutor] Выполняю ноду: %s" % node_data.title)
	return true

func interrupt() -> void:
	print("[TestExecutor] Прервано")
