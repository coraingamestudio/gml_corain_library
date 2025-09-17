/// @description Insert description here
// You can write your code in this editor
/// @description Insert description here
// You can write your code in this editor
//Version 0.0.01
#macro NOT_SET -1
#macro NULLPTR  0

#macro STOP_ITERATING     0
#macro CONTINUE_ITERATING 1

#region LISTS
function Linked_List_Node(right = NULLPTR, value = NOT_SET)
{
	self.right = right;
	self.value = value;
}

function Doubly_Linked_List_Node(left = NULLPTR, right = NULLPTR, value = NOT_SET) constructor
{
	self.left  = left;
	self.right = right;
	self.value = value;
}

function node_is_head(node)
{
	return node.left == NULLPTR;
}

function iteration_information(node, index)
{
	return {
		current_node : node,
		index        : index
	};
}

function linked_list_iterate(list, func)
{
	var i = 0;
	while (true)
	{
		if (func(iteration_information(list, i)) == STOP_ITERATING or list.right == NULLPTR) return list;	
		list  = list.right;
		i    += 1;
	}
}

function linked_list_length(list)
{
	var length  = 0;
	var current = list;
	while (true)
	{
		if (current == NULLPTR)
		{
			return length;
		}
		
		length += 1;
		current = current.right
	}
}

function doubly_linked_list_create(starting_node_amount = 1)
{
	if (starting_node_amount < 1)
	{
		return NULLPTR;
	}
	
	var head    = new Doubly_Linked_List_Node();
	var current = head;
	var next    = NULLPTR
	
	repeat (starting_node_amount - 1)
	{
		next               = new Doubly_Linked_List_Node();
		current.right      = next;
		current.right.left = current;
		current            = next;
	}
	
	return head;
}

function doubly_linked_list_insert_at_index(list, index, value)
{
	var element_at_index = list;
	while (index > 0)
	{
		element_at_index = element_at_index.right;
		index -= 1;
	}
	
	var new_element       = Doubly_Linked_List_Node(element_at_index.left, element_at_index, value);
	element_at_index.left = new_element;
}

function doubly_linked_list_insert_head(list, value)
{
	var new_element = new Doubly_Linked_List_Node(NULLPTR, list, value);
	list.left       = new_element;
	return new_element;
}

function doubly_linked_list_insert_tail(list, value)
{
	var last_element = list;
	while (last_element.right != NULLPTR)
	{
		last_element = last_element.right;
	}
	
	var new_element    = new Doubly_Linked_List_Node(last_element, NULLPTR, value);
	last_element.right = new_element;
	return new_element;
}

function doubly_linked_list_remove_node(node)
{
	if (node.left == NULLPTR)
	{
		node.value = NOT_SET;
		return;
	}
	
	node.left.right = node.right;
	node.right.left = node.left;
}

function doubly_linked_list_reverse_iterate(list, func)
{
	var i = 0;
	while (list != NULLPTR)
	{
		if (func(iteration_information(list, i)) == STOP_ITERATING) return list;
		list  = list.left;
		i    += 1;
	}
}

function doubly_linked_list_print(list, define_value = undefined)
{
	var str = "";
	while (true)
	{
		//if (list.left != NULLPTR)
		//{
		//	str += "^\n|\nv";
		//}
		
		if (define_value == undefined)
		{
			str += "\t\t\t" + string(list.value);
		}
		else
		{
			str += "\t\t\t" + define_value(list.value);
		}
		
		if (list.right != NULLPTR)
		{
			//str += "|\nv";
			str  += "\n\t\t\t^\n\t\t\t|\n\t\t\tv\n";		
			list  = list.right;
		}
		else
		{
			break;
		}
	}
	
	show_debug_message(str);
}

function doubly_linked_list_copy(list)
{
	var element = new Doubly_Linked_List_Node(NULLPTR, NULLPTR, list.value);
	var head    = element;
	while (list.right != NULLPTR)
	{
		list               = list.right
		element.right      = new Doubly_Linked_List_Node(NULLPTR, NULLPTR, list.value);
		element.right.left = element
		element            = element.right;
	}
	
	return head;
}

#endregion
#region Arrays
function Array(initial_size = 64) constructor
{
	self.data     = array_create(initial_size);
	self.capacity = initial_size;
	self.index    = -1;
}

function array_size(array)
{
	//show_debug_message(array);
	return array.index + 1;
}

function array_push(array, value)
{
	if (array.index >= array.capacity)
	{
		array_grow(array);
	}
	
	array.index             += 1;
	array.data[array.index]  = value
}

function array_pop(array)
{
	if (index >= 0)
	{
		return data[index--];
	}
}

function array_grow(array, factor = 2)
{
	with (array)
	{
		var temp  = array_create(capacity * factor);
		for (var i = 0; i < capacity; i += 1)
		{
			temp[i] = data[i];
		}
		
		data      = temp;
		capacity *= factor;
	}
}

function array_at(array, index)
{
	return array.data[index];
}

function array_at_safe(array, index)
{
	with (array)
	{
		if (index < 0 or index >= capacity)
		{
			show_error($"Array acess out of bound:\n\tAcessing at index {index} when capacity is {capacity}", true);
			return NaN;
		}

		return data[index];
	}
}
#endregion