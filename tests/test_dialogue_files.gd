extends AbstractTest

const ROOT: String = "user://dm_dialogue_files_test"


func _before_each() -> void:
	_remove(ROOT)
	for dir: String in [ROOT, ROOT + "/kept", ROOT + "/ignored/deeper"]:
		DirAccess.make_dir_recursive_absolute(dir)
	for file: String in [ROOT + "/a.dialogue", ROOT + "/kept/b.dialogue", ROOT + "/ignored/c.dialogue", ROOT + "/ignored/deeper/d.dialogue", ROOT + "/ignored/.gdignore"]:
		FileAccess.open(file, FileAccess.WRITE).store_string("")


func _after_each() -> void:
	_remove(ROOT)


func test_a_folder_with_a_gdignore_is_not_searched_for_dialogue() -> void:
	var found: PackedStringArray = DMCache._get_dialogue_files_in_filesystem(ROOT)
	assert(found.has(ROOT + "/a.dialogue") and found.has(ROOT + "/kept/b.dialogue"), "The dialogue in the project is found.")
	assert(not found.has(ROOT + "/ignored/c.dialogue") and not found.has(ROOT + "/ignored/deeper/d.dialogue"), "Nothing below a .gdignore is found.")
	assert(found.size() == 2, "Only those two.")


func _remove(path: String) -> void:
	if not DirAccess.dir_exists_absolute(path):
		return
	for dir: String in DirAccess.get_directories_at(path):
		_remove(path.path_join(dir))
	for file: String in DirAccess.get_files_at(path):
		DirAccess.remove_absolute(path.path_join(file))
	DirAccess.remove_absolute(path)
