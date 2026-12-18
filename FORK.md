# GodotFlow's fork of Dialogue Manager

Branch `godotflow`, on upstream v4.2.0 (bbf9d2a). What it adds, for the GodotFlow projects that use it through ggg:

- **Completion through a chain of calls** (`components/code_edit.gd`): on a `do` / `set` / inline mutation the
  editor completed the last dotted name only, cut at the first `(` it met going back, so nothing completed after a
  call. Now the chain at the end of the line is taken as a whole -- a call's arguments (and the strings in them)
  passed over -- and a call in it resolves to the class its method returns: `FeelFx.shake_heavy.only(Feel.UI).`
  offers what `only()` returns has. `get_chain_segments("a.b(x).c")` is `["a", "b()", "c"]`.
- Members whose names start with `_` (private by convention) are not offered.
- **A folder with a `.gdignore` is not searched for dialogue** (`utilities/dialogue_cache.gd`
  `_get_dialogue_files_in_filesystem`): the walk skipped only `.godot` and `.tmp`, so another project's checkout kept
  in an ignored folder (a plugin's dev clone and its test fixtures, under GodotFlow's `addons_source/`) had its
  `.dialogue` files added to the project's translation templates (`translations_pot_files`) at every import.
  `tests/test_dialogue_files.gd`. Upstream main (1a9a379) still walks the same way.
