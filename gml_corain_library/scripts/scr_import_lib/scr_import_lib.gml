// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function import_corain_lib()
{
	instance_create_depth(0, 0, 0, clib);
	show_debug_message($"clib version {clib.get_version()} was imported");
}