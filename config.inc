    Rectangle {
        id: panel
        z: 10
        visible: false
        width: root.width
        y: Math.max(0, root.statusBarHeight)
        height: root.availableHeight
        color: "#121d27"
        property string mode: "menu"
        property string appPath
        property string original
        property string title
        readonly property bool editing: mode === "name"
        function focusPanel() {
            if (editing) field.forceActiveFocus()
            else choices.forceActiveFocus()
        }
        function finish() {
            visible = false
            field.focus = false
            root.takeFocus()
        }
        function back() {
            if (mode === "menu") finish()
            else openMenu()
        }
        function list(rows) {
            choices.model = rows
            choices.currentIndex = 0
            choices.positionViewAtBeginning()
            visible = true
            focusPanel()
        }
        function openMenu() {
            touch.cancelMove()
            var idx = view.currentIndex
            if (idx < 0 || idx >= view.items.length) { finish(); root.stockConfig(); return }
            var a = view.items[idx].item
            appPath = a.filePath
            original = a.title
            mode = "menu"
            title = root.displayName(a)
            var rows = [{label:"Rename shortcut",cmd:"name"},{label:"Replace app",cmd:"replace"}]
            if (idx > 0) rows.push({label:"Move up",cmd:"up"})
            if (idx + 1 < view.count) rows.push({label:"Move down",cmd:"down"})
            rows.push({label:"Add app",cmd:"add"})
            if (view.count > 1) rows.push({label:"Remove shortcut",cmd:"remove"})
            rows.push({label:root.showIcons ? "Hide icons" : "Show icons",cmd:"icons"})
            rows.push({label:"Home settings",cmd:"settings"})
            list(rows)
        }
        function pick(command) {
            var used = root.currentPaths()
            var src = root.applicationSource
            var rows = []
            var policy = {cameraEnabled:AccessPolicy.cameraAppEnabled,
                          browserEnabled:AccessPolicy.browserEnabled,
                          developerMode:developerMode.value,
                          systemGroup:AccessControl.hasGroup(AccessControl.RealUid, "sailfish-system")}
            for (var i=0; src && i<src.itemCount; ++i) {
                var app = src.get(i)
                if (app && used.indexOf(app.filePath)<0 && HomeApplications.selectable(app,policy))
                    rows.push({label:app.title, icon:app.iconId, cmd:"pick", path:app.filePath})
            }
            rows.sort(function(a,b) { return a.label.localeCompare(b.label) })
            mode = command
            title = command === "add" ? "Add app" : "Replace " + title
            list(rows)
        }
        function saveName() {
            if (!editing || !visible) return
            var dict = root.aliases()
            var name = field.text.trim()
            if (!name || name === original) delete dict[appPath]
            else dict[appPath] = name
            names.value = JSON.stringify(dict)
            finish()
        }
        function choose() {
            if (editing) { saveName(); return }
            var choice = choices.model[choices.currentIndex]
            if (!choice) return
            var paths = root.currentPaths()
            var i = paths.indexOf(appPath)
            if (i < 0) { finish(); return }
            switch (choice.cmd) {
            case "name":
                mode = "name"
                title = "Rename shortcut"
                field.text = root.aliases()[appPath] || original
                field.forceActiveFocus()
                field.selectAll()
                return
            case "replace": case "add": pick(choice.cmd); return
            case "pick":
                if (paths.indexOf(choice.path) !== -1) return
                if (mode === "add") i = paths.length
                paths[i] = choice.path
                break
            case "remove": paths.splice(i,1); break
            case "up": case "down":
                var to = i + (choice.cmd === "up" ? -1 : 1)
                if (to < 0 || to >= paths.length) return
                paths.splice(i,1)
                paths.splice(to,0,appPath)
                i = to
                break
            case "icons": icons.value = !icons.value; finish(); return
            case "settings": finish(); root.stockConfig(); return
            default: return
            }
            root.setPaths(paths,i)
            finish()
        }
        MouseArea { anchors.fill: parent }
        Text {
            id: caption
            x: 28; width: parent.width-56
            height: 78
            verticalAlignment: Text.AlignVCenter
            font.family: root.entryFontFamily
            font.pixelSize: 30
            text: panel.title
            color: "#89e4e5"
            textFormat: Text.PlainText
            elide: Text.ElideRight
        }
        ListView {
            id: choices
            visible: !panel.editing
            anchors { left: parent.left; right: parent.right; top: caption.bottom; bottom: parent.bottom; bottomMargin: 12 }
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            Keys.onPressed: {
                if (event.key === Qt.Key_Back || event.key === Qt.Key_Escape) {
                    event.accepted=true; panel.back()
                } else SilicaPrivate.KeyNavigationConfig.acceptActivateKey(event, enabled)
            }
            Keys.onReleased: {
                if (SilicaPrivate.KeyNavigationConfig.acceptActivateKey(event, enabled)) panel.choose()
            }
            delegate: MouseArea {
                width: choices.width
                height: 60
                onClicked: { choices.currentIndex = index; panel.choose() }
                Rectangle {
                    anchors.fill: parent
                    anchors.leftMargin: 12; anchors.rightMargin: 12
                    radius: 10
                    color: index === choices.currentIndex ? "#295362" : "transparent"
                }
                Native.LauncherIcon {
                    x: 28; anchors.verticalCenter: parent.verticalCenter
                    size: 38
                    visible: !!modelData.icon
                    icon: modelData.icon || ""
                }
                Text {
                    x: modelData.icon ? 80 : 28
                    width: parent.width-x-24
                    anchors.verticalCenter: parent.verticalCenter
                    color: "#f2f8fc"
                    text: modelData.label
                    font.pixelSize: 26
                    textFormat: Text.PlainText
                    elide: Text.ElideRight
                }
            }
        }
        TextField {
            id: field
            width: parent.width
            y: caption.height
            visible: panel.editing
            enabled: visible
            maximumLength: 32
            color: "white"
            placeholderText: panel.original
            label: "Home screen only"
            EnterKey.onClicked: panel.saveName()
            SoftKeys.center: SoftKeyAction {
                text: "Save"
                onTriggered: panel.saveName()
            }
            SoftKeys.left: SoftKeyAction {
                text: "Back"
                onTriggered: panel.back()
            }
            SoftKeys.right: SoftKeyAction {
                text: "Reset"
                onTriggered: { field.text = ""; panel.saveName() }
            }
        }
    }
