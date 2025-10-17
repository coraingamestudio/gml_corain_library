/// @description Insert description here
// You can write your code in this editor
version_major = 0;
version_minor = 1;

function get_version()
{
	return string(version_major) + "." + string(version_minor);
}

#macro NO_FEATHER_DOCUMENTATION //

#macro NOT_SET -1
#macro NULLPTR  0

#macro STOP_ITERATING     0
#macro CONTINUE_ITERATING 1

function pointer(value)
{
	return {
		deref : value
	}
}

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

///@Desc Checks if a node of a doubly linked list is the head
///@param {struct} node Doubly linked list node
///@return {bool}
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

//NO DOC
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

//NO DOC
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

//NO DOC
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

//NO DOC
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

//NO DOC
function doubly_linked_list_insert_head(list, value)
{
	var new_element = new Doubly_Linked_List_Node(NULLPTR, list, value);
	list.left       = new_element;
	return new_element;
}

//NO DOC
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

//NO DOC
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

//NO DOC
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

//NO DOC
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

//NO DOC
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
function Array(initial_size = 64, starting_value = NOT_SET) constructor
{
	self.data     = array_create(initial_size, starting_value);
	self.capacity = initial_size;
	self.index    = -1;
}

///@desc   Returns the maximum number of elements in an array
///@param   {Struct.Array} array
///@returns {real}
function array_cap(array)
{
	return array.capacity;
}

///@desc   Returns the number of elements in an array
///@param   {Struct.Array} array
///@returns {real}
function array_len(array)
{
	//show_debug_message(array);
	return array.index + 1;
}

///@desc Clears the array, meaning that pushing a value after calling this function will assign that value to the first index
///@param {Struct.Array} array array to clear
function array_clear(array)
{
	array.index = -1;
}

//NO DOC
function array_last(array)
{
	return array.index >= 0? array_at(array, array.index) : undefined;
}

//NO DOC
function array_pushback(array, value)
{
	if (array.index >= array.capacity)
	{
		array_grow(array);
	}
	
	array.index             += 1;
	array.data[array.index]  = value
}

//NO DOC
function array_duplicate(array, initial_size = 0, initial_value = NOT_SET)
{
	var cap  = array_cap(array);
	var temp = new Array(max(initial_size, cap), initial_value);
	for (var i = 0; i < cap; i += 1)
	{
		array_write(temp, i, array_at(array, i));
	}
	return temp;
}

///@desc    Removes last element and returns it
///@param   {Struct.Array} array
///@returns {any}
function array_pop(array)
{
	if (array.index >= 0)
	{
		return array.data[array.index--];
	}
}

///@desc    Grows the size of an array with the specified factor of growth
///@param   {Struct.Array} array
///@param   {real} factor factor to grow the array
function array_grow(array, factor = 2)
{
	with (array)
	{
		var temp  = array_create(capacity * factor, NOT_SET);
		for (var i = 0; i < capacity; i += 1)
		{
			temp[i] = data[i];
		}
		
		data      = temp;
		capacity *= factor;
	}
}

///@desc    Gets the value at an index with no bounds-checking
///@param   {Struct.Array} array
///@param   {real} i index
///@returns {any}
function array_at(array, index)
{
	return array.data[index];
}

///@desc    Gets the value at an index with bounds-checking
///@param   {Struct.Array} array
///@param   {real} i index
///@returns {any}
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

//NO DOC
function array_write(array, i, value)
{
	array.data[i] = value;
}

///@param   {real} initial_width dynamic width
///@param   {real} height fixed height
function Array2D(width, initial_height, starting_value = NOT_SET) constructor
{
	if (width <= 0 or initial_height <= 0)
	{
		show_error($"Creating a 2D array with sizes: (w: {width}, h: {initial_height})", true);
		return;
	}
	
	self.width  = width; // Do not change this after creating the array
	self.height = initial_height;
	
	self.data = array_create(width * height, starting_value);
}

//NO DOC
function array_2d_len(array)
{
	return array.width * array.height;
}

///@desc    Translates a 2D index into a 1D index
///@param   {Struct.Array2D} array
///@param   {real} i first index component
///@param   {real} j second index component
///@returns {real}
function array_2d_to_1d_index(array, i, j)
{
	return i * array.height + j; 
}

///@desc    Translates a 1D index into a 2D index
///@param   {Struct.Array2D} array
///@param   {real} i index to convert
///@returns {Struct.Point2D}
function array_1d_to_2d_index(array, i)
{
	return new Point2D(i % array.width, i div array.width); 
}

///@desc    Gets the value at an 2D index with no bounds-checking
///@param   {Struct.Array2D} array
///@param   {real} i first index component
///@param   {real} j second index component
///@returns {any}
function array_2d_at(array, i, j)
{
	return array.data[array_2d_to_1d_index(array, i, j)];
}

///@desc    Gets the value at a point representing a 2D index with no bounds-checking
///@param   {Struct.Array2D} array
///@param   {Struct.Point2D, Struct.Vector2D} point point to use as index
///@returns {any}
function array_2d_at_point(array, point)
{
	return array_2d_at(array, point.x, point.y);
}

///@desc    Gets the value at an 1D index with no bounds-checking
///@param   {Struct.Array2D} array
///@param   {real} i index
///@returns {any}
function array_2d_at_flat(array, i)
{
	return array.data[i];
}

//NO DOC
function array_2d_is_index_in_bounds(array, i, j)
{
	return (i >= 0 and j >= 0) and (i < array.width and j < array.height);
}

//NO DOC
function array_2d_bounds_check(array, i, j)
{
	if (!array_2d_is_index_in_bounds(array, i, j))
	{
		show_error($"Invalid Array2D index: array[{i}][{j}], size is (w: {array.width}, h: {array.height})", true);
	}
}

///@desc    Gets the value at a 2D index with bounds-checking
///@param   {Struct.Array2D} array
///@param   {real} i first index component
///@param   {real} j second index component
///@returns {any}
function array_2d_at_safe(array, i, j)
{	
	array_2d_bounds_check(array, i, j);
	return array.data[array_2d_to_1d_index(array, i, j)];
}

///@desc    Writes the value at a 1D index with no bounds-checking
///@param   {Struct.Array2D} array
///@param   {real} i index
///@param   {any} value to write at the index
function array_2d_write_flat(array, i, value)
{
	array.data[i] = value;
}

///@desc    Writes the value at a 2D index with no bounds-checking
///@param   {Struct.Array2D} array
///@param   {real} i first index component
///@param   {real} j second index component
///@param   {any} value to write at the index
function array_2d_write(array, i, j, value)
{
	array.data[array_2d_to_1d_index(array, i, j)] = value;
}

//NO DOC
function array_2d_write_safe(array, i, j, value)
{
	array_2d_bounds_check(array, i, j);
	array_2d_write(array, i, j, value);
	//array.data[array_2d_to_1d_index(array, i, j)] = value;
}

///@param {Struct.Array2D} array
///@param {bool} insert_new_line (= false) Should a new line be insert for every outer comma
///@returns {string}
function array_2d_to_string(array, insert_new_line = false)
{
	var str = "[\n\t";
	for (var j = 0; j < array.height; j += 1)
	{
		str += "[";
		for (var i = 0; i < array.width; i += 1)
		{
			str += string(array_2d_at(array, i, j)) + ((i == array.width - 1)? "" : ", ");
		}
		
		var is_last_iteration = (j == array.height - 1); 
		str += "]" + (is_last_iteration? "" : ", ") + (insert_new_line? "\n" : "") + (is_last_iteration? "" : "\t");
	}
	str += "]";
	return str;
}

///@desc A picker is used to pick values of an array and then remove them from the array. Choosing a name out of an array of names and the excluding the possibility of that name being picked again, for example.
///@param {array, Struct.Array} array array of values to pick from. Can be a normal array or clib.Array.
///@param {bool} copy_array (= false) the picker needs to modify its array, if this variable is true, the original array passed will not be modified.
function Picker(array, copy_array = false) constructor
{
	self.data   = NOT_SET;
	self.length = 0;
	
	if (is_array(array))
	{
		data = array;
	}
	else if (is_instanceof(array, nameof(Array)))
	{
		data = array.data;
	}
	else
	{
		show_error("Invalid value passed into picker", true);
		return;
	}
	
	length = array_length(data);
	
	if (copy_array)
	{
		var temp = data;
		data     = array_create(length);
		for (var i = 0; i < length; i += 1)
		{
			data[i] = temp[i];
		}
	}
}

///@desc Randomly picks a value but doesn't remove it, returns undefined if the array is empty.
///@param {Struct.Picker} picker
///@returns {any, undefined}
function picker_pick_keep(picker)
{
	if (picker.length <= 0) return undefined;
	
	return picker.data[irandom_range(0, picker.length - 1)];
}

///@desc Randomly picks a value and then removes it, returns undefined if the array is empty.
///@param {Struct.Picker} picker
///@returns {any, undefined}
function picker_pick(picker)
{
	if (picker.length <= 0) return undefined;
	var index = irandom_range(0, picker.length - 1);
	var value = picker.data[index];

	picker.data[index]  = picker.data[picker.length - 1];
	picker.length      -= 1;
	return value;
}
#endregion
#region Surfaces
/// @desc Resizes a surface.
/// @param {Id.Surface} surface surface to set size of
/// @param {real}    width     width  to set
/// @param {real}    height    height to set
/// @returns {Id.Surface}
function surface_set_size(surface, width, height)
{
	if (!surface_exists(surface))
	{
		return surface_create(width, height);	
	}
	
	if (surface_get_width(surface) != width or surface_get_height(surface) != height)
	{
		surface_resize(surface, width, height);
	}
	
	return surface;
}
#endregion

#region Vectors and general structures
function Point2D(_x = 0, _y = 0) constructor
{
	self.x = _x;
	self.y = _y;
}

//NO DOC
function point_set(_point, _x, _y)
{
	_point.x = _x;
	_point.y = _y;
}

//NO DOC
function point_set_point(_point, source_point)
{
	point_set(_point, source_point.x, source_point.y);
}

//NO DOC
function point_copy(point)
{
	return new Point2D(point.x, point.y);
}

///@desc Rectangle structure defined as two points, where the two components of the first point are less than the two components of the second point
///@param {Struct.Point2D, Struct.Vector2D} p1 first point
///@param {Struct.Point2D, Struct.Vector2D} p2 second point
function Rectangle(p1, p2) constructor
{
	self.p1 = p1;
	self.p2 = p2;
}

///@desc Returns the width of a rectangle
///@param {Struct.Rectangle} rectangle the rectangle to get the width of
///@returns {real}
function rectangle_width(rectangle)
{
	return rectangle.p2.x - rectangle.p1.x;
}

///@desc Returns the height of a rectangle
///@param {Struct.Rectangle} rectangle the rectangle to get the height of
///@returns {real}
function rectangle_height(rectangle)
{
	return rectangle.p2.y - rectangle.p1.y;
}

//NO DOC
function draw_rec(rectangle, outline = false)
{
	draw_rectangle(rectangle.p1.x, rectangle.p1.y, rectangle.p2.x, rectangle.p2.y, outline);
}

//NO DOC
function draw_rec_alpha(rectangle, outline = false, alpha = 1)
{
	draw_set_alpha(alpha);
	draw_rec(rectangle, outline);
	draw_set_alpha(1)
}

///@desc Checks if a point is inside a rectangle
///@param {Struct.Point2D, Struct.Vector2D} point the point to check intersection
///@param {Struct.Rectangle} rectangle the rectangle to base the intersection
///@returns {bool}
function point_in_rec(point, rectangle)
{
	return point_in_rectangle(point.x, point.y, rectangle.p1.x, rectangle.p1.y, rectangle.p2.x, rectangle.p2.y);
}

function Vector2D(_x = 0, _y = 0) constructor
{
	self.x = _x;
	self.y = _y;
}
#endregion

#region Alternative functions
///@desc  Alternative function to draw_rectangle
///@param {real} x horizontal component
///@param {real} y vertical component
///@param {real} width
///@param {real} height
function draw_rectangle_alt(x, y, width, height, outline = false)
{
	draw_rectangle(x, y, x + width, y + height, outline);
}
#endregion