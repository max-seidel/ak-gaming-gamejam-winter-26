class_name TypeCheck
## A static class, designed to help with Node type checks.

## Returns true if the [param node]'s type is a child of the type defined in [param is_of_super_type].
## Respects custom scripts [code]class_name[/code] overrides.
## If [param super_type] is empty, returns [code]true[/code].
static func is_of_super_type(object: Object, super_type: String) -> bool:
	if super_type.is_empty():
		return true
	if object == null:
		return false
		
	var script: Script = object.get_script()
	if script != null:		
		var base_script: Script = script
		while base_script != null:
			if base_script.get_global_name() == super_type:
				return true
			base_script = base_script.get_base_script()

	return object.is_class(super_type)