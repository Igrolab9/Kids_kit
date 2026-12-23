# test_graph.gd
extends Node

func _ready() -> void:
	var registry = NodeExecutorRegistry.new()
	registry.register(&"KidNodeData", TestExecutor.new())
	
	var graph_data = KidGraphData.new()
	
	var node1 = KidNodeData.new()
	node1.title = "Старт"
	node1.id = &"start"
	node1.node_type = &"KidNodeData"  # ← ЯВНО УКАЗЫВАЕМ ТИП
	
	var node2 = KidNodeData.new()
	node2.title = "Финиш"
	node2.id = &"end"
	node2.node_type = &"KidNodeData"  # ← ЯВНО УКАЗЫВАЕМ ТИП
	
	graph_data.add_node(node1)
	graph_data.add_node(node2)
	graph_data.start_node_id = &"start"
	graph_data.connect_nodes(&"start", 0, &"end", 0)
	
	var interpreter = GraphInterpreter.new(registry)
	interpreter.graph_completed.connect(func(): print("✅ Граф завершён!"))
	interpreter.start(graph_data)
