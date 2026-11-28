$start
$replace
proc sparetime_eat_end {} {
	global sparetime_disappointment sparetime_eat_item
	set sparetime_eat_item 0
	sparetime_check_in 0
	set sparetime_disappointment 0.0
$with
proc sparetime_eat_end {} {
	global sparetime_disappointment sparetime_eat_item
	if {[lsearch [inv_list this] $sparetime_eat_item]!=-1} {
		log "mealtime ends, so I will drop my leftovers ([get_objname $sparetime_eat_item])"
		beamto_world $sparetime_eat_item
	}
	set sparetime_eat_item 0
	sparetime_check_in 0
	set sparetime_disappointment 0.0
$end
$start
$replace
	if {$arzt == 0 } {
		set patient 0
	} else {
		set patient [call_method $sparetime_current_place_ref get_patient]
	}
$with
	set patient [call_method $sparetime_current_place_ref get_patient]
$end
$start
$replace
			4 {
				tasklist_add this "walk_dummy $sparetime_current_place_ref 19"
$with
			4 {
				tasklist_add this "walk_dummy $sparetime_current_place_ref 17"
$end

$start
$replace
	if {![obj_valid $sparetime_current_place_ref]} {sparetime_checkin 0}
$with
	if {![obj_valid $sparetime_current_place_ref]} {
		// BugFix #5: was "sparetime_checkin" (typo), the script error let the gnome wait forever
		sparetime_ill_reset
		return
	}
$end
$start
$replace
proc sparetime_ill_end {} {
	global sparetime_current_place_ref 
	set arzt [call_method $sparetime_current_place_ref get_worker]
	;#if {$arzt==0} {}
	call_method $sparetime_current_place_ref set_current_todo 0
	call_method $sparetime_current_place_ref set_patient 0
	tasklist_add this "prod_anim illend"	
	tasklist_add this "walk_dummy $sparetime_current_place_ref 3"
$with
proc sparetime_ill_end {} {
	global sparetime_current_place_ref
	// BugFix #5: the hospital may be gone, and only the patient may reset the current treatment
	if {[obj_valid $sparetime_current_place_ref]} {
		if {[call_method $sparetime_current_place_ref get_patient] == [get_ref this]} {
			call_method $sparetime_current_place_ref set_current_todo 0
			call_method $sparetime_current_place_ref set_patient 0
		}
		tasklist_add this "prod_anim illend"
		if {![get_boxed $sparetime_current_place_ref]} {
			tasklist_add this "walk_dummy $sparetime_current_place_ref 3"
		}
	}
$end
$start
$replace
		if {[set sparetime_seat [prod_guest guestfree $hospital]]!=-1} {
$with
		// BugFix #5: do not walk into a hospital that is switched off or does not heal
		if {[get_prod_enabled $hospital] && [get_prod_slot_cnt $hospital _Heilen] != 0 && [set sparetime_seat [prod_guest guestfree $hospital]]!=-1} {
$end
$start
$replace
			if {[get_prod_slot_cnt $hospital _Heilen] != 0} {
$with
			// BugFix #5: a switched off hospital does not heal
			if {[get_prod_slot_cnt $hospital _Heilen] != 0 && [get_prod_enabled $hospital]} {
$end
$start
$before
proc sparetime_random {} {
$put
// BugFix #5: leave the hospital if it was removed, packed, switched off or healing was disabled
proc sparetime_ill_validate {} {
	global sparetime_current_place sparetime_current_place_ref current_occupation
	if {$sparetime_current_place != "Krankenhaus"} {return}
	set hospital $sparetime_current_place_ref
	if {[obj_valid $hospital]} {
		if {![get_boxed $hospital] && [get_prod_enabled $hospital] && [get_prod_slot_cnt $hospital _Heilen] != 0} {return}
	}
	log "[get_objname this] leaves hospital $hospital (removed, packed or switched off)"
	sparetime_ill_end
	sparetime_ill_reset
}
// BugFix #5: forget the hospital and the healing goal, so that the gnome chooses a new sparetime activity
proc sparetime_ill_reset {} {
	global current_occupation sparetime_goal sparetime_goal_reached sparetime_emergency
	sparetime_check_in 0
	if {$current_occupation == "ill"} {set current_occupation "idle"}
	set sparetime_goal ""
	set sparetime_goal_reached 2
	set sparetime_emergency 0
}

$end
