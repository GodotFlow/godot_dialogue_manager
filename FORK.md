# GodotFlow's fork of Dialogue Manager

Branch `godotflow`, on upstream v4.2.0 (bbf9d2a). What it adds, for the GodotFlow projects that use it through ggg:

- **Completion through a chain of calls** (`components/code_edit.gd`): on a `do` / `set` / inline mutation the
  editor completed the last dotted name only, cut at the first `(` it met going back, so nothing completed after a
  call. Now the chain at the end of the line is taken as a whole -- a call's arguments (and the strings in them)
  passed over -- and a call in it resolves to the class its method returns: `FeelFx.shake_heavy.only(Feel.UI).`
  offers what `only()` returns has. `get_chain_segments("a.b(x).c")` is `["a", "b()", "c"]`.
- Members whose names start with `_` (private by convention) are not offered.
