@tool
extends EditorPlugin
## A portrait-only activity makes Android imply that a portrait screen is
## required, and Google Play then blocks the release for leaving out tablets,
## PCs and XR devices. Declaring the feature as optional keeps the game in
## portrait everywhere while letting those devices install it.

var _export: ManifestExtras


func _enter_tree() -> void:
	_export = ManifestExtras.new()
	add_export_plugin(_export)


func _exit_tree() -> void:
	remove_export_plugin(_export)
	_export = null


class ManifestExtras extends EditorExportPlugin:
	func _get_name() -> String:
		return "AndroidManifestExtras"


	func _supports_platform(platform: EditorExportPlatform) -> bool:
		return platform is EditorExportPlatformAndroid


	func _get_android_manifest_element_contents(_platform: EditorExportPlatform, _debug: bool) -> String:
		return '<uses-feature android:name="android.hardware.screen.portrait" android:required="false" />\n'
