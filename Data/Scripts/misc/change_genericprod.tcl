$start
$replace
		if {[get_objtype this]=="production"} {
			set_buildupanim
		}
$with
		if {([get_objtype this]=="production") && (([get_objclass this] != "Krankenhaus") || ([call_method this get_current_todo] == 0))} {
			set_buildupanim
		}
$end
$start
$replace
		set_boxed this 0
		hide_obj_ghost this
$with
		set_boxed this 0
		hide_obj_ghost this
		// BugFix #34: the warehouse turns the collision of stored boxes off. Turn it on again for buildings,
		// not every class does it in init (some only in obj_init). Other types keep the logic of their init.
		if {[lsearch {production energy} [get_objtype this]] != -1} {
			set_collision this 1
		}
$end