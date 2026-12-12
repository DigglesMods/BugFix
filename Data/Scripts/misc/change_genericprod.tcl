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
		// BugFix #34: set the box model. Otherwise the box keeps the model of the construction site.
		// It isn't visible, but the collision uses it, so e.g. a box
		// in the top shelf of a warehouse can block building in the floor above.
		// Building it up sets the building models again (set_buildupanim), but not for Abfluss
		// (model only set in obj_init, smaller than the box anyway).
		if {[get_objclass this] != "Abfluss"} {
			set_anim this kiste.standard 0 0
		}
$end
$start
$replace
	handle_event evt_timer_init {
		if {[get_boxed this] == 0} {
$with
	handle_event evt_timer_init {
		// BugFix #34: new boxes get the box model too (obj_init of the class sets the building model, see packtobox),
		// and new boxes of buildings the collision a packed building has (some classes set it only in init).
		// Sent by genericprod with -text1 bugfix_newbox. BugFix #52: no own event, the engine has only 128 event names.
		if {[event_get this -text1] == "bugfix_newbox"} {
			if {[get_boxed this]} {
				if {[get_objclass this] != "Abfluss"} {
					set_anim this kiste.standard 0 0
				}
				if {[lsearch {production energy} [get_objtype this]] != -1} {
					set_collision this 1
				}
			}
		} elseif {[get_boxed this] == 0} {
$end
$start
$replace
	set_buildupstate this 1
#	set_collision this 1
$with
	set_buildupstate this 1
#	set_collision this 1
	// BugFix #34: after obj_init of the class and its delayed inits
	timer_event this evt_timer_init -text1 bugfix_newbox -attime [expr {[gettime]+2}]
$end