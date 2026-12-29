        // One stationary grab surface survives delegate recycling during long drags.
        // ListView steals ordinary flicks. Only a stationary hold takes over the grab.
        MouseArea {
            id: touch
            parent: view.contentItem
            z: 5
            y: view.contentY
            width: view.width
            height: view.height
            preventStealing: arranging
            property int from: -1
            property int to: -1
            property real finger: 0
            property real offset: 0
            property real startY: 0
            property real startX: 0
            property bool moved: false
            property bool held: false
            property bool scrollStop: false
            readonly property bool arranging: from >= 0
            readonly property real maxOffset: Math.max(0, view.count * view.rowHeight - height)
            readonly property real edge: Math.min(height / 4, view.rowHeight * 0.72)
            readonly property real velocity: !arranging || !moved || !maxOffset ? 0 :
                finger < edge && view.contentY > view.originY ? -Math.min(1, (edge - finger) / edge) :
                finger > height-edge && view.contentY < view.originY + maxOffset ?
                    Math.min(1, (finger - height + edge) / edge) : 0
            function rowAt(y) {
                return Math.floor((view.contentY - view.originY + y) / view.rowHeight)
            }
            function track(y) {
                finger = Math.max(0, Math.min(height, y))
                to = Math.max(0, Math.min(view.count-1, rowAt(finger + offset)))
            }
            function cancelMove() {
                from = -1
                to = -1
            }
            function drop() {
                if (!arranging) return
                var a = from, b = to
                var scroll = view.contentY - view.originY
                cancelMove()
                if (a === b || b < 0 || a >= view.count || b >= view.count) return
                var paths = root.currentPaths()
                paths.splice(b, 0, paths.splice(a, 1)[0])
                root.setPaths(paths, b)
                view.contentY = view.originY + Math.max(0, Math.min(maxOffset, scroll))
            }
            onPressed: {
                scrollStop = view.flicking
                startX = mouse.x
                startY = mouse.y
                moved = false
                held = false
            }
            onPressAndHold: {
                held = true
                if (moved || scrollStop || view.moving || view.count < 2) return
                var i = rowAt(mouse.y)
                if (i < 0 || i >= view.count) return
                offset = (i + 0.5) * view.rowHeight - (mouse.y + view.contentY - view.originY)
                finger = mouse.y
                to = i
                from = i
            }
            onPositionChanged: {
                if (Math.abs(mouse.y-startY) > 9 || Math.abs(mouse.x-startX) > 9) moved = true
                if (arranging) track(mouse.y)
            }
            onReleased: {
                if (!arranging) return
                if (mouse.x < 0 || mouse.x > width) cancelMove()
                else { track(mouse.y); drop() }
            }
            onCanceled: cancelMove()
            onClicked: {
                if (held || moved || scrollStop || view.moving) return
                var i = rowAt(mouse.y)
                if (i < 0 || i >= view.count) return
                view.currentIndex = i
                view.forceActiveFocus()
                root.activateCurrent()
            }
            Timer {
                interval: 20
                repeat: true
                running: touch.arranging && touch.pressed && touch.velocity !== 0 && root.visible
                onTriggered: {
                    view.contentY = view.originY + Math.max(0, Math.min(touch.maxOffset,
                        view.contentY - view.originY + touch.velocity * view.rowHeight * 0.14))
                    touch.track(touch.finger)
                }
            }
            Rectangle {
                id: floating
                visible: touch.arranging
                readonly property var app: touch.arranging && view.items[touch.from] ?
                        view.items[touch.from].item : null
                width: Math.min(parent.width-16, root.groupWidth+58)
                height: view.rowHeight-4
                x: Math.round((parent.width-width)/2)
                y: Math.round(Math.max(0, Math.min(parent.height-height,
                    touch.finger + touch.offset - height/2)))
                radius: Math.min(18, height/3)
                color: "#f01b303f"
                border.width: 2
                border.color: "#8de7dc"
                Native.LauncherIcon {
                    anchors.verticalCenter: parent.verticalCenter
                    x: 14
                    size: root.appIconSize
                    visible: root.showIcons
                    icon: floating.app ? floating.app.iconId : ""
                }
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: 14 + root.iconSpace
                    width: parent.width-x-56
                    text: floating.app ? root.displayName(floating.app) : ""
                    font.family: root.entryFontFamily
                    font.pixelSize: root.entryFontSize
                    textFormat: Text.PlainText
                    color: "white"
                    elide: Text.ElideRight
                }
                Column {
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width-38
                    spacing: 5
                    Repeater {
                        model: 3
                        Rectangle { width: 20; height: 3; radius: 1.5; color: "#8de7dc" }
                    }
                }
            }
            Rectangle {
                visible: touch.maxOffset > 0 && (view.moving || touch.arranging)
                x: parent.width - 7
                width: 4
                radius: 2
                color: Theme.primaryColor
                opacity: 0.65
                height: Math.max(26, parent.height * view.visibleArea.heightRatio)
                y: (parent.height-height) * Math.max(0, Math.min(1,
                    (view.contentY-view.originY)/Math.max(1, touch.maxOffset)))
            }
        }
