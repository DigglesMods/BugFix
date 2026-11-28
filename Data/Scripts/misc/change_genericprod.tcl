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
		// BugFix #34: boxes have no collision (e.g. in a warehouse), unpackfrombox restores it
		set bugfix_collision [get_collision this]
		set_collision this 0
$end
$start
$replace
		set_boxed this 0
		hide_obj_ghost this
$with
		set_boxed this 0
		hide_obj_ghost this
		// BugFix #34: restore the collision the object had before it became a box, init may change it
		// (not every class turns it on in init, some only in obj_init). Boxes from older savegames
		// have no stored value: turn it on for buildings.
		if {[info exists bugfix_collision]} {
			set_collision this $bugfix_collision
		} elseif {[lsearch {production energy} [get_objtype this]] != -1} {
			set_collision this 1
		}
$end
$start
$replace
	def_event evt_timer_init
$with
	// BugFix #34: new boxes have no collision (some classes turn it on in obj_init or in a delayed init),
	// unpackfrombox restores it
	def_event evt_bugfix_boxcollision
	handle_event evt_bugfix_boxcollision {
		if {[get_boxed this]} {
			set bugfix_collision [get_collision this]
			set_collision this 0
		}
	}

	def_event evt_timer_init
$end
$start
$replace
	set_buildupstate this 1
#	set_collision this 1
$with
	set_buildupstate this 1
#	set_collision this 1
	// BugFix #34: runs after obj_init of the class and after delayed inits (doors: 1 second)
	timer_event this evt_bugfix_boxcollision -attime [expr {[gettime]+2}]
$end