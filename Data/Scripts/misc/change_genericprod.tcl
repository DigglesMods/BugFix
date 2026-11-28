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
		for {set index 0} {$index<16} {incr index} { free_particlesource this $index }
		set_boxed this 1
$with
		for {set index 0} {$index<16} {incr index} { free_particlesource this $index }
		set_boxed this 1
		// BugFix #34: a box must not collide (e.g. in a warehouse), unpackfrombox turns it on again
		set_collision this 0
$end
$start
$replace
		set_boxed this 0
		hide_obj_ghost this
$with
		set_boxed this 0
		hide_obj_ghost this
		// BugFix #34: packtobox and the warehouse turn the collision off. Buildings have collision,
		// doors, traps and elevators don't. Not every class turns it on in init (some only in obj_init).
		if {[lsearch {production energy} [get_objtype this]] != -1} {
			set_collision this 1
		}
$end