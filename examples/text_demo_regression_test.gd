extends SceneTree

var _demo: Object

func _initialize() -> void:
    call_deferred("_run")

func _run() -> void:
    var ui := UIConfigHelper.getInstance()
    ui.registerFont("default", "res://Resources/fonts/NotoSansSC-Regular.ttf")
    ui.setDefaultFont("default")

    UIPackage.addPackage("res://Resources/UI/Basics")
    var ui_root := GRoot.create(root)
    if ui_root == null:
        push_error("TextDemo regression: GRoot creation failed")
        quit(1)
        return

    _demo = UIPackage.createObject("Basics", "Demo_Text")
    if _demo == null:
        push_error("TextDemo regression: Demo_Text creation failed")
        quit(1)
        return

    ui_root.addChild(_demo)
    await process_frame
    var input := _demo.getChild("n22") as GTextInput
    if input == null:
        push_error("TextDemo regression: published text input is missing")
        quit(1)
        return
    input.setSingleLine(true)
    var native := input.getDisplayObject().get_child(0) as LineEdit
    if native == null or native.alignment != HORIZONTAL_ALIGNMENT_LEFT or native.placeholder_text != "Your Name Here":
        push_error("TextDemo regression: single-line input lost default alignment or placeholder")
        quit(1)
        return
    input.text = "FairyGUI"
    if native.text != "FairyGUI" or native.alignment != HORIZONTAL_ALIGNMENT_LEFT:
        push_error("TextDemo regression: input value or default alignment changed")
        quit(1)
        return
    print("TextDemo regression test passed")
    GRoot.cleanup()
    _demo = null
    # Let queued Node frees run before terminating the headless SceneTree.
    await create_timer(0.1).timeout
    quit(0)
