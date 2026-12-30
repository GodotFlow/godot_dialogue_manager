# GodotFlow's fork of Dialogue Manager

Branch `godotflow`, on upstream v4.2.0 (bbf9d2a). What it adds, for the GodotFlow projects that use it through ggg:

- **Completion through a chain of calls** (`components/code_edit.gd`): on a `do` / `set` / inline mutation the
  editor completed the last dotted name only, cut at the first `(` it met going back, so nothing completed after a
  call. Now the chain at the end of the line is taken as a whole -- a call's arguments (and the strings in them)
  passed over -- and a call in it resolves to the class its method returns: `FeelFx.shake_heavy.only(Feel.UI).`
  offers what `only()` returns has. `get_chain_segments("a.b(x).c")` is `["a", "b()", "c"]`.
- Members whose names start with `_` (private by convention) are not offered.
- **A class added while the editor runs completes at once** (`components/code_edit.gd`): the list of classes was
  collected when the editor started and when a project setting changed; a new script (a generated one: a level's names)
  was missing from completion until a restart. It is collected again on `EditorFileSystem.script_classes_updated`
  (about 20 ms with 980 classes), and the members remembered for 10 s are dropped then.
- **`when` takes a list** (`dialogue_manager.gd` `_check_case_value`): `when Level.ANY_OF_THESE` matches a value that is
  in the list, the same as `when in Level.ANY_OF_THESE`. Upstream compared the value with the list itself, so the branch
  was never taken. `tests/test_state.gd` `test_a_list_matches_any_of_its_values`.
- **A folder with a `.gdignore` is not searched for dialogue** (`utilities/dialogue_cache.gd`
  `_get_dialogue_files_in_filesystem`): the walk skipped only `.godot` and `.tmp`, so another project's checkout kept
  in an ignored folder (a plugin's dev clone and its test fixtures, under GodotFlow's `addons_source/`) had its
  `.dialogue` files added to the project's translation templates (`translations_pot_files`) at every import.
  `tests/test_dialogue_files.gd`. Upstream main (1a9a379) still walks the same way.
- **A jump into a file that was new when the importing one was compiled** (`dialogue_resource.gd` `from_reference`): when
  a new `.dialogue` and one that imports it are imported in the same scan, the new one has no UID yet, and
  `=> alias/cue` was stored as `res://file.dialogue@line`. Loading `uid://res://...` failed ("Invalid UID") and the
  dialogue stopped, until the importing file was saved again. A path is now loaded as a path. `tests/test_jumps.gd`
  `test_a_jump_into_a_file_that_had_no_uid_when_compiled`.
- **A mutation can ask to be waited for** (`dialogue_manager.gd` `wait_for_this_mutation`): a game that fast-forwards gets
  its lines with `MutationBehaviour.DoNotWait`, and a `do` that opens a shop or a map was passed by, the next `if` reading
  a result that was not there yet. Such a mutation calls `DialogueManager.wait_for_this_mutation()` before its first
  `await`. `tests/test_state.gd` `test_a_mutation_can_ask_to_be_waited_for`.
