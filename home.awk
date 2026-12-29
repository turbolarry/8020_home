# Insert only our own fragments into the hash-verified launcher on the device.
function section(name,    file,line,status) {
    file = parts "/" name ".inc"
    while ((status = getline line < file) > 0) print line
    close(file)
    if (status < 0) exit 1
}
NR==8 { print "import Sailfish.Lipstick 1.0 as Native" }
NR==8 { print "import Sailfish.Policy 1.0" }
NR==8 { print "import Sailfish.AccessControl 1.0" }
NR==30 { section("shortcuts"); next }
NR==37 { print "        onValueChanged: if (view && !saving) view._rebuild()"; next }
NR==38 { print "    }"; section("config"); next }
# Keep the shell's statusOffset fixed. Only the inner ListView scrolls.
NR==42 { print "    readonly property real contentY: 0"; next }
NR==189 { print "        text: panel.visible ? \"Back\" : qsTrId(\"commodore-la-softkey_config\")" }
NR==189 { print "        onTriggered: panel.visible ? panel.back() : panel.openMenu()" }
NR>=189 && NR<=190 { next }
NR==195 { print "        text: panel.visible ? (panel.editing ? \"Save\" : \"OK\") : qsTrId(\"commodore-la-softkey_run\")" }
NR>=195 && NR<=195 { next }
NR==201 { print "        text: panel.visible ? (panel.editing ? \"Reset\" : \"Done\") : qsTrId(\"commodore-la-softkey_drawer\")" }
NR==201 { print "        onTriggered: {" }
NR==201 { print "            if (!panel.visible) root.applicationGridRequested()" }
NR==201 { print "            else if (panel.editing) { field.text = \"\"; panel.saveName() }" }
NR==201 { print "            else panel.finish()" }
NR==201 { print "        }" }
NR>=201 && NR<=202 { next }
NR==205 { print "    function stockConfig() {" }
NR>=205 && NR<=205 { next }
NR==213 { print "        if (touch.arranging) return" }
NR==213 { print "        if (panel.visible) { panel.choose(); return }" }
NR==226 { print "        if (panel.visible) { panel.focusPanel(); return }" }
NR==243 { print "        if (!visible) { touch.cancelMove(); panel.visible = false }" }
NR==267 {
    print "        visible: !panel.visible"
    print "        enabled: visible"
    print "        clip: contentHeight > height || touch.arranging"
    print "        boundsBehavior: Flickable.StopAtBounds"
}
NR==271 { print "        // rebuilds the visible delegates."; next }
NR==275 {
    print "            touch.cancelMove()"
    print "            var found = root.resolveRows()"
}
NR>=275 && NR<=276 { next }
NR==299 {
    print "        readonly property real rowHeight: Math.max(48, Math.min("
    print "            Math.floor(root.availableHeight / Math.min(6, Math.max(1,count))),"
    print "            Math.round(root.entryFontSize * 2.1)))"
}
NR>=299 && NR<=304 { next }
NR==311 { next }
NR==312 { print "        interactive: count * rowHeight > height && !touch.arranging"; next }
NR==359 { print "            opacity: view.activeFocus && view.currentIndex >= 0 && !touch.arranging ? 1.0 : 0.0"; next }
NR==437 {
    section("reorder")
    print "        delegate: Item {"
    print "            opacity: index === touch.from ? 0 : 1"
    print "            transform: Translate {"
    print "                y: !touch.arranging ? 0 : index > touch.from && index <= touch.to ? -view.rowHeight :"
    print "                    index < touch.from && index >= touch.to ? view.rowHeight : 0"
    print "                Behavior on y {"
    print "                    enabled: touch.arranging && SilicaPrivate.Config.transitionAnimations"
    print "                    NumberAnimation { duration: 115; easing.type: Easing.OutCubic }"
    print "                }"
    print "            }"
    next
}
NR>=451 && NR<=455 { next }
NR==442 { print "            readonly property real textWidth: root.groupWidth" }
NR>=442 && NR<=442 { next }
NR==457 { print "            Native.LauncherIcon {" }
NR==457 { print "                id: appIcon" }
NR==457 { print "                visible: root.showIcons" }
NR==457 { print "                anchors.verticalCenter: parent.verticalCenter" }
NR==457 { print "                x: root.leftEdge" }
NR==457 { print "                size: root.appIconSize" }
NR==457 { print "                icon: modelData && modelData.item ? modelData.item.iconId : \"\"" }
NR==457 { print "            }" }
NR==457 { print "" }
NR==463 { print "                x: root.leftEdge + root.iconSpace - root.outlineMargin" }
NR>=463 && NR<=463 { next }
NR==478 { print "                                               root.groupWidth - root.iconSpace))" }
NR==478 { print "                    horizontalAlignment: Text.AlignLeft" }
NR>=478 && NR<=479 { next }
NR==482 { print "                    text: modelData && modelData.item ? root.displayName(modelData.item) : \"\"" }
NR==482 { print "                    textFormat: Text.PlainText" }
NR>=482 && NR<=482 { next }
{ print }
