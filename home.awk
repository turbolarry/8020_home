NR==8 { print "import Sailfish.Lipstick 1.0 as Native" }
NR==8 { print "import Sailfish.Policy 1.0" }
NR==8 { print "import Sailfish.AccessControl 1.0" }
NR==30 { print "    // Stock Settings owns slots 1–5. Store only the extra slot separately." }
NR==30 { print "    ConfigurationValue {" }
NR==30 { print "        id: extra" }
NR==30 { print "        key: \"/desktop/feature-commodore/shortcuts/sixth\"" }
NR==30 { print "        defaultValue: \"\"" }
NR==30 { print "        onValueChanged: if (view) view._rebuild()" }
NR==30 { print "    }" }
NR==30 { print "    ConfigurationValue {" }
NR==30 { print "        id: names" }
NR==30 { print "        key: \"/desktop/feature-commodore/shortcuts/labels\"" }
NR==30 { print "        defaultValue: \"{}\"" }
NR==30 { print "    }" }
NR==30 { print "    ConfigurationValue {" }
NR==30 { print "        id: icons" }
NR==30 { print "        key: \"/desktop/feature-commodore/shortcuts/icons\"" }
NR==30 { print "        defaultValue: true" }
NR==30 { print "    }" }
NR==30 { print "    ConfigurationValue {" }
NR==30 { print "        id: developerMode" }
NR==30 { print "        key: \"/sailfish/developermode/enabled\"" }
NR==30 { print "        defaultValue: false" }
NR==30 { print "    }" }
NR==30 { print "    ConfigurationValue {" }
NR==30 { print "        id: loaded" }
NR==30 { print "        key: \"/desktop/feature-commodore/shortcuts/loaded\"" }
NR==30 { print "        defaultValue: \"\"" }
NR==30 { print "    }" }
NR==30 { print "    Timer {" }
NR==30 { print "        interval: 900" }
NR==30 { print "        running: true" }
NR==30 { print "        onTriggered: {" }
NR==30 { print "            if (view.count > 0 && view.currentItem) loaded.value = \"v1:\" + view.count" }
NR==30 { print "        }" }
NR==30 { print "    }" }
NR==30 { print "    readonly property bool showIcons: icons.value" }
NR==30 { print "    readonly property int appIconSize: Math.max(18, Math.min(46, Math.floor(view.rowHeight * 0.68)))" }
NR==30 { print "    readonly property int iconSpace: showIcons ? appIconSize + 16 : 0" }
NR==30 { print "    readonly property int groupWidth: Math.min(Math.round(width * 0.77), Math.round(8.4 * entryFontSize) + iconSpace)" }
NR==30 { print "    readonly property int leftEdge: Math.round((width-groupWidth)/2)" }
NR==30 { print "    function combined() {" }
NR==30 { print "        var paths = []" }
NR==30 { print "        var stock = homeApplications.value || []" }
NR==30 { print "        for (var i=0; i<stock.length && i<5; ++i) paths.push(stock[i])" }
NR==30 { print "        if (extra.value && paths.indexOf(extra.value) < 0) paths.push(extra.value)" }
NR==30 { print "        return paths" }
NR==30 { print "    }" }
NR==30 { print "    function aliases() {" }
NR==30 { print "        try { return JSON.parse(names.value) || {} } catch (e) { return {} }" }
NR==30 { print "    }" }
NR==30 { print "    function displayName(app) {" }
NR==30 { print "        return aliases()[app.filePath] || app.title" }
NR==30 { print "    }" }
NR==30 { print "    function currentPaths() {" }
NR==30 { print "        var rows = []" }
NR==30 { print "        for (var i=0; i<view.items.length; ++i) rows.push(view.items[i].item.filePath)" }
NR==30 { print "        return rows" }
NR==30 { print "    }" }
NR==30 { print "    function setPaths(paths, selected) {" }
NR==30 { print "        if (!paths.length || paths.length > 6) return" }
NR==30 { print "        extra.value = paths.length === 6 ? paths[5] : \"\"" }
NR==30 { print "        homeApplications.value = paths.slice(0, 5)" }
NR==30 { print "        view._rebuild()" }
NR==30 { print "        view.currentIndex = Math.max(0, Math.min(selected,view.count-1))" }
NR==30 { print "    }" }
NR==30 { print "" }
NR>=30 && NR<=30 { next }
NR==38 { print "    }" }
NR==38 { print "" }
NR==38 { print "    Rectangle {" }
NR==38 { print "        id: panel" }
NR==38 { print "        z: 10" }
NR==38 { print "        visible: false" }
NR==38 { print "        width: root.width" }
NR==38 { print "        y: Math.max(0, root.statusBarHeight)" }
NR==38 { print "        height: root.availableHeight" }
NR==38 { print "        color: \"#121d27\"" }
NR==38 { print "        property string mode: \"menu\"" }
NR==38 { print "        property string appPath" }
NR==38 { print "        property string original" }
NR==38 { print "        property string title" }
NR==38 { print "        readonly property bool editing: mode === \"name\"" }
NR==38 { print "        function focusPanel() {" }
NR==38 { print "            if (editing) field.forceActiveFocus()" }
NR==38 { print "            else choices.forceActiveFocus()" }
NR==38 { print "        }" }
NR==38 { print "        function finish() {" }
NR==38 { print "            visible = false" }
NR==38 { print "            field.focus = false" }
NR==38 { print "            root.takeFocus()" }
NR==38 { print "        }" }
NR==38 { print "        function back() {" }
NR==38 { print "            if (mode === \"menu\") finish()" }
NR==38 { print "            else openMenu()" }
NR==38 { print "        }" }
NR==38 { print "        function list(rows) {" }
NR==38 { print "            choices.model = rows" }
NR==38 { print "            choices.currentIndex = 0" }
NR==38 { print "            choices.positionViewAtBeginning()" }
NR==38 { print "            visible = true" }
NR==38 { print "            focusPanel()" }
NR==38 { print "        }" }
NR==38 { print "        function openMenu() {" }
NR==38 { print "            var idx = view.currentIndex" }
NR==38 { print "            if (idx < 0 || idx >= view.items.length) { finish(); root.stockConfig(); return }" }
NR==38 { print "            var a = view.items[idx].item" }
NR==38 { print "            appPath = a.filePath" }
NR==38 { print "            original = a.title" }
NR==38 { print "            mode = \"menu\"" }
NR==38 { print "            title = root.displayName(a)" }
NR==38 { print "            var rows = [{label:\"Rename shortcut\",cmd:\"name\"},{label:\"Replace app\",cmd:\"replace\"}]" }
NR==38 { print "            if (idx > 0) rows.push({label:\"Move up\",cmd:\"up\"})" }
NR==38 { print "            if (idx + 1 < view.count) rows.push({label:\"Move down\",cmd:\"down\"})" }
NR==38 { print "            if (view.count < 6) rows.push({label:\"Add app\",cmd:\"add\"})" }
NR==38 { print "            if (view.count > 1) rows.push({label:\"Remove shortcut\",cmd:\"remove\"})" }
NR==38 { print "            rows.push({label:root.showIcons ? \"Hide icons\" : \"Show icons\",cmd:\"icons\"})" }
NR==38 { print "            rows.push({label:\"Home settings\",cmd:\"settings\"})" }
NR==38 { print "            list(rows)" }
NR==38 { print "        }" }
NR==38 { print "        function pick(command) {" }
NR==38 { print "            var used = root.currentPaths()" }
NR==38 { print "            var src = root.applicationSource" }
NR==38 { print "            var rows = []" }
NR==38 { print "            var policy = {cameraEnabled:AccessPolicy.cameraAppEnabled," }
NR==38 { print "                          browserEnabled:AccessPolicy.browserEnabled," }
NR==38 { print "                          developerMode:developerMode.value," }
NR==38 { print "                          systemGroup:AccessControl.hasGroup(AccessControl.RealUid, \"sailfish-system\")}" }
NR==38 { print "            for (var i=0; src && i<src.itemCount; ++i) {" }
NR==38 { print "                var app = src.get(i)" }
NR==38 { print "                if (app && used.indexOf(app.filePath)<0 && HomeApplications.selectable(app,policy))" }
NR==38 { print "                    rows.push({label:app.title, icon:app.iconId, cmd:\"pick\", path:app.filePath})" }
NR==38 { print "            }" }
NR==38 { print "            rows.sort(function(a,b) { return a.label.localeCompare(b.label) })" }
NR==38 { print "            mode = command" }
NR==38 { print "            title = command === \"add\" ? \"Add app\" : \"Replace \" + title" }
NR==38 { print "            list(rows)" }
NR==38 { print "        }" }
NR==38 { print "        function saveName() {" }
NR==38 { print "            if (!editing || !visible) return" }
NR==38 { print "            var dict = root.aliases()" }
NR==38 { print "            var name = field.text.trim()" }
NR==38 { print "            if (!name || name === original) delete dict[appPath]" }
NR==38 { print "            else dict[appPath] = name" }
NR==38 { print "            names.value = JSON.stringify(dict)" }
NR==38 { print "            finish()" }
NR==38 { print "        }" }
NR==38 { print "        function choose() {" }
NR==38 { print "            if (editing) { saveName(); return }" }
NR==38 { print "            var choice = choices.model[choices.currentIndex]" }
NR==38 { print "            if (!choice) return" }
NR==38 { print "            var paths = root.currentPaths()" }
NR==38 { print "            var i = paths.indexOf(appPath)" }
NR==38 { print "            if (i < 0) { finish(); return }" }
NR==38 { print "            switch (choice.cmd) {" }
NR==38 { print "            case \"name\":" }
NR==38 { print "                mode = \"name\"" }
NR==38 { print "                title = \"Rename shortcut\"" }
NR==38 { print "                field.text = root.aliases()[appPath] || original" }
NR==38 { print "                field.forceActiveFocus()" }
NR==38 { print "                field.selectAll()" }
NR==38 { print "                return" }
NR==38 { print "            case \"replace\": case \"add\": pick(choice.cmd); return" }
NR==38 { print "            case \"pick\":" }
NR==38 { print "                if (paths.indexOf(choice.path) !== -1) return" }
NR==38 { print "                if (mode === \"add\") i = paths.length" }
NR==38 { print "                paths[i] = choice.path" }
NR==38 { print "                break" }
NR==38 { print "            case \"remove\": paths.splice(i,1); break" }
NR==38 { print "            case \"up\": case \"down\":" }
NR==38 { print "                var to = i + (choice.cmd === \"up\" ? -1 : 1)" }
NR==38 { print "                if (to < 0 || to >= paths.length) return" }
NR==38 { print "                paths.splice(i,1)" }
NR==38 { print "                paths.splice(to,0,appPath)" }
NR==38 { print "                i = to" }
NR==38 { print "                break" }
NR==38 { print "            case \"icons\": icons.value = !icons.value; finish(); return" }
NR==38 { print "            case \"settings\": finish(); root.stockConfig(); return" }
NR==38 { print "            default: return" }
NR==38 { print "            }" }
NR==38 { print "            root.setPaths(paths,i)" }
NR==38 { print "            finish()" }
NR==38 { print "        }" }
NR==38 { print "        MouseArea { anchors.fill: parent }" }
NR==38 { print "        Text {" }
NR==38 { print "            id: caption" }
NR==38 { print "            x: 28; width: parent.width-56" }
NR==38 { print "            height: 78" }
NR==38 { print "            verticalAlignment: Text.AlignVCenter" }
NR==38 { print "            font.family: root.entryFontFamily" }
NR==38 { print "            font.pixelSize: 30" }
NR==38 { print "            text: panel.title" }
NR==38 { print "            color: \"#89e4e5\"" }
NR==38 { print "            textFormat: Text.PlainText" }
NR==38 { print "            elide: Text.ElideRight" }
NR==38 { print "        }" }
NR==38 { print "        ListView {" }
NR==38 { print "            id: choices" }
NR==38 { print "            visible: !panel.editing" }
NR==38 { print "            anchors { left: parent.left; right: parent.right; top: caption.bottom; bottom: parent.bottom; bottomMargin: 12 }" }
NR==38 { print "            clip: true" }
NR==38 { print "            boundsBehavior: Flickable.StopAtBounds" }
NR==38 { print "            Keys.onPressed: {" }
NR==38 { print "                if (event.key === Qt.Key_Back || event.key === Qt.Key_Escape) {" }
NR==38 { print "                    event.accepted=true; panel.back()" }
NR==38 { print "                } else SilicaPrivate.KeyNavigationConfig.acceptActivateKey(event, enabled)" }
NR==38 { print "            }" }
NR==38 { print "            Keys.onReleased: {" }
NR==38 { print "                if (SilicaPrivate.KeyNavigationConfig.acceptActivateKey(event, enabled)) panel.choose()" }
NR==38 { print "            }" }
NR==38 { print "            delegate: MouseArea {" }
NR==38 { print "                width: choices.width" }
NR==38 { print "                height: 60" }
NR==38 { print "                onClicked: { choices.currentIndex = index; panel.choose() }" }
NR==38 { print "                Rectangle {" }
NR==38 { print "                    anchors.fill: parent" }
NR==38 { print "                    anchors.leftMargin: 12; anchors.rightMargin: 12" }
NR==38 { print "                    radius: 10" }
NR==38 { print "                    color: index === choices.currentIndex ? \"#295362\" : \"transparent\"" }
NR==38 { print "                }" }
NR==38 { print "                Native.LauncherIcon {" }
NR==38 { print "                    x: 28; anchors.verticalCenter: parent.verticalCenter" }
NR==38 { print "                    size: 38" }
NR==38 { print "                    visible: !!modelData.icon" }
NR==38 { print "                    icon: modelData.icon || \"\"" }
NR==38 { print "                }" }
NR==38 { print "                Text {" }
NR==38 { print "                    x: modelData.icon ? 80 : 28" }
NR==38 { print "                    width: parent.width-x-24" }
NR==38 { print "                    anchors.verticalCenter: parent.verticalCenter" }
NR==38 { print "                    color: \"#f2f8fc\"" }
NR==38 { print "                    text: modelData.label" }
NR==38 { print "                    font.pixelSize: 26" }
NR==38 { print "                    textFormat: Text.PlainText" }
NR==38 { print "                    elide: Text.ElideRight" }
NR==38 { print "                }" }
NR==38 { print "            }" }
NR==38 { print "        }" }
NR==38 { print "        TextField {" }
NR==38 { print "            id: field" }
NR==38 { print "            width: parent.width" }
NR==38 { print "            y: caption.height" }
NR==38 { print "            visible: panel.editing" }
NR==38 { print "            enabled: visible" }
NR==38 { print "            maximumLength: 32" }
NR==38 { print "            color: \"white\"" }
NR==38 { print "            placeholderText: panel.original" }
NR==38 { print "            label: \"Home screen only\"" }
NR==38 { print "            EnterKey.onClicked: panel.saveName()" }
NR==38 { print "            SoftKeys.center: SoftKeyAction {" }
NR==38 { print "                text: \"Save\"" }
NR==38 { print "                onTriggered: panel.saveName()" }
NR==38 { print "            }" }
NR==38 { print "            SoftKeys.left: SoftKeyAction {" }
NR==38 { print "                text: \"Back\"" }
NR==38 { print "                onTriggered: panel.back()" }
NR==38 { print "            }" }
NR==38 { print "            SoftKeys.right: SoftKeyAction {" }
NR==38 { print "                text: \"Reset\"" }
NR==38 { print "                onTriggered: { field.text = \"\"; panel.saveName() }" }
NR==38 { print "            }" }
NR==38 { print "        }" }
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
NR==213 { print "        if (panel.visible) { panel.choose(); return }" }
NR==226 { print "        if (panel.visible) { panel.focusPanel(); return }" }
NR==243 { print "        if (!visible && panel && panel.visible) panel.visible = false" }
NR==267 { print "        visible: !panel.visible" }
NR==267 { print "        enabled: visible" }
NR==271 { print "        // rebuilds up to six delegates, which is free." }
NR>=271 && NR<=271 { next }
NR==275 { print "            var found = HomeApplications.resolve(root.combined()," }
NR>=275 && NR<=275 { next }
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
