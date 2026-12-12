# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/).

## [v1.6.2] - 2026-12-12
### Fixed
- bugfix: babies did not work anymore (no name, not listed, did not grow up) when BugFix v1.6.1 was used together with other mods that add events, e.g. ProductionStatistics and Recycling. The game has room for only 128 event names, the vanilla scripts already use 125, and v1.6.1 added one for new boxes. BugFix uses an existing event for it now (thanks to soutrain for reporting) #52
### Compatibility
- Needs DigglesModManager 1.0 or later. The config.json declares it (`modManagerVersion`), DigglesModManager 1.5 or later checks it.

## [v1.6.1] - 2026-11-29
### Fixed
- bugfix: replaces the fix of v1.6 for stored boxes blocking building in the floor above a warehouse (it turned the collision of boxes off, so many buildings, e.g. most sparetime buildings, had no collision after being unpacked). The real cause: packed boxes kept the (invisible) model of the construction site and their collision used it. Packing now sets the box model (boxes that are already affected: build them up and pack them again); new boxes also get the box model, new boxes of buildings collision 1 like packed ones (thanks to saibantes) #34

## [v1.6] - 2026-11-28
### Added
- bugfix: when the floor is already cluttered with stuff, gnomes might fail to lay down an item they just produced (ported from the RevisedPlanner mod, thanks to saibantes) #26
- bugfix: hospital might get stuck when a patient dies during treatment (ported from the RevisedPlanner mod, thanks to saibantes) #25
- bugfix: fixed the goal for mood during sparetime activities (ported from the RevisedPlanner mod, thanks to saibantes) #27
- bugfix: removed duplicate code section, thus reducing mood loss due to bad sleep quality by 50% (ported from the RevisedPlanner mod, thanks to saibantes) #28
- bugfix: fixed hospital animations (ported from the RevisedPlanner mod, thanks to saibantes) #30
- bugfix: fixed some work-time idle animations (ported from the RevisedPlanner mod, thanks to saibantes) #35
- bugfix: relatives were not detected correctly when gnomes search a partner (mother was not considered) (thanks to Stritch for reporting) #29
- bugfix: missing text "transport" shown when a gnome carries material to a production site (thanks to saibantes for reporting) #36
- bugfix: when a gnome checked in directly at a sparetime place (without reservation), the reservation flag and disappointment value were only set locally, so stale global values were used later (ported from the RevisedPlanner mod, thanks to saibantes) #43
- new console command `fix_fenris` which puts Fenris back on his throne if he was removed before the mod was installed (thanks to saibantes) #31
- bugfix: missing techtree texts for gold, iron, crystal and bar service (German and English, thanks to Landvogt90 for the German texts) #9
- bugfix: German activity text of fighting gnomes ("kampf" -> "kämpft gegen") (thanks to Landvogt90 for the hint) #11
- bugfix: wrong animation state when a gnome leaves the gym (thanks to saibantes for reporting) #33
- bugfix: packed buildings that were built before could block placing buildings in the floor above a warehouse (thanks to saibantes for reporting) #34
- bugfix: gnomes dying of old age no longer go to (and occupy) the hospital during their sparetime (thanks to saibantes for reporting) #20
- bugfix: sick gnomes kept waiting at a hospital that was switched off, packed or removed, or whose healing was disabled; after removing the hospital they got stuck forever (also in savegames, which are repaired on load) (thanks to Landvogt90 for reporting) #5
- bugfix: a waiting gnome leaving the hospital no longer aborts the treatment of the current patient (thanks to Landvogt90 for reporting) #5

## [v1.5] - 2024-08-25
### Added
- bugfix: workaround for when the bowling alley is stuck because the gnome registered as current bowler has left somehow. (thanks to saibantes)
- bugfix: the first position of bowlers would become unusable in certain situations. (thanks to saibantes)
- bugfix: other bowling guests can cheer or boo at the current bowler. (thanks to saibantes)
- bugfix: gnomes could no longer use the disco and would leave immediately after arriving. (thanks to saibantes)
- bugfix: Fenris isn't found in his lair in the lava world. (thanks to saibantes)
- bugfix: gnomes stayed invisible sometimes after visiting the brothel. (thanks to saibantes) #14 #21
- bugfix: the energy coverage is shown when the gym or hospital are selected. (thanks to saibantes) #19 #22
- bugfix: gnomes still have food in their inventory when sparetime ends. (thanks to saibantes) #18 #23

### Changes
- enhanced bugfix of 4 guests at bar error (thanks to saibantes)

## [v1.4] - 2021-01-11
### Added
- bugfix: When 4 guests are in the bar, an error occured
- bugfix: Sawmill had problems with hamsters as ingredient
- bugfix: German typos (thanks to Landvogt90 & NanitOne)

### Changes
- support for Russian language
- support for Czech language


### Compatibility
- only compatible with DigglesModManager 1.0.0 or later

## [v1.3] - 2020-12-10
### Added
- bugfix: Grubs of farms were not detected as usable items (for cooking).

## [v1.2] - 2020-05-12
### Added
- bugfix: Sometimes books did not fly when placed via F9
- Fixed wrong weapon/shield combinations (thanks to tomscorer)


## [v1.1] - 2019-03-12
### Changes
- support for polish game version. (thanks to Saguro)

## [v1.0] - 2018-07-26
### Added
- bugfix: gnome age bug
- bugfix: forever pregnant bug
- bugfix: wrong calculation transport experience
- bugfix: syntax and spell errors
