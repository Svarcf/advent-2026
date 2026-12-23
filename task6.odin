package main

import Collections "collections/set"
import "core:container/queue"
import "core:fmt"
import "core:os"
import "core:strings"


Node :: struct {
	key:       int,
	neighbors: [dynamic]^Node,
}

QueueStruct :: struct {
	node:     ^Node,
	distance: int,
}

bfs :: proc(node: ^Node) -> int {
	q: queue.Queue(QueueStruct)
	queue.init(&q)
	visited := make(Collections.Set)
	defer delete(visited)
	queue.push_back(&q, QueueStruct{node, 0})
	Collections.set_add(&visited, node.key)
	max_distance := 0

	for queue.len(q) > 0 {
		current := queue.pop_front(&q)

		for neighbour in current.node.neighbors {
			if (!Collections.set_contains(&visited, neighbour.key)) {
				queue.push_back(&q, QueueStruct{neighbour, current.distance + 1})
				Collections.set_add(&visited, neighbour.key)
				if (current.distance + 1 > max_distance) {
					max_distance = current.distance + 1
				}
			}
		}
	}

	return max_distance
}

create_graph :: proc(data: []byte) -> map[string]^Node {
	node_map := make(map[string]^Node)
	text := strings.trim_right(string(data), "\n")
	lines := strings.split(text, "\n", context.allocator)

	for line in lines {
		connection := strings.split(line, "-")
		current_node := connection[0]
		nodes := strings.split(connection[1], ",")

		is_exist := current_node in node_map

		if !is_exist {
			node := new(Node)
			node^ = Node{convert_number(current_node), make([dynamic]^Node)}
			node_map[current_node] = node
		}

		for n in nodes {
			is_exist := n in node_map
			if !is_exist {
				node := new(Node)
				node^ = Node{convert_number(n), make([dynamic]^Node)}
				node_map[n] = node
			}
			append(&node_map[current_node].neighbors, node_map[n])
			append(&node_map[n].neighbors, node_map[current_node])
		}
	}
	return node_map
}

task6 :: proc(file_path: string) {
	data, err := os.read_entire_file_from_path(file_path, context.allocator)
	if err != nil {
		panic("Error reading the file")
	}
	graph := create_graph(data)

	min := max(int)
	center: ^Node
	for key, node in graph {
		max_distance := bfs(node)
		if (max_distance < min) {
			min = max_distance
			center = node
		}
	}

	fmt.println("CENTER IS", center.key)
}
