import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0
import Nemo.DBus 2.0

ApplicationWindow {
    id: app
    allowedOrientations: Orientation.Portrait

    ConfigurationValue {
        id: view
        key: "/desktop/sailfish/silica/home_view"
        defaultValue: ""
    }
    ConfigurationValue {
        id: loaded
        key: "/desktop/feature-commodore/shortcuts/loaded"
        defaultValue: ""
    }
    readonly property bool enhanced: /\/callback-home-v2\/Home\.qml$/.test(view.value)
    readonly property bool original: view.value === "/usr/share/feature-commodore/launcher/CallbackLauncher.qml"
    readonly property bool legacy: /\/(8020-home\/layout\.[a-zA-Z0-9]+|callback-home-v1)\/Home\.qml$/.test(view.value)
    property bool waiting: false
    property bool requested: false
    property string errorMessage: ""
    readonly property bool ready: enhanced && /^v2:[1-9][0-9]*$/.test(loaded.value)
    readonly property bool succeeded: requested ? ready : original
    onSucceededChanged: if (waiting && succeeded) waiting = false

    DBusInterface {
        id: manager
        bus: DBus.SessionBus
        service: "org.freedesktop.systemd1"
        path: "/org/freedesktop/systemd1"
        iface: "org.freedesktop.systemd1.Manager"
    }
    function changeView() {
        if (waiting || !(enhanced || original || legacy)) return
        errorMessage = ""
        requested = !enhanced
        waiting = true
        var unit = requested ? "callback-home@on.service" : "callback-home@off.service"
        manager.typedCall("StartUnit", [{type:"s",value:unit},{type:"s",value:"replace"}],
                          function() { if (app.succeeded) app.waiting=false },
                          function() {
                              app.waiting=false
                              app.errorMessage="Couldn’t start the switch. Restart your phone and try again."
                          })
    }
    Timer {
        interval: 23000
        running: app.waiting
        onTriggered: {
            app.waiting=false
            if (!app.succeeded) app.errorMessage="Home didn’t confirm the change. Check your software version."
        }
    }
    initialPage: Component {
        Page {
            id: page
            SilicaFlickable {
                anchors.fill: parent
                contentHeight: column.height + 2*Theme.paddingLarge
                Column {
                    id: column
                    width: page.width
                    spacing: Theme.paddingLarge
                    PageHeader { title: "8020 Home" }
                    Image {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: Math.min(94, page.height*0.15)
                        height: width
                        source: "/usr/share/icons/hicolor/108x108/apps/callback-home.png"
                    }
                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: page.width - 2*Theme.horizontalPageMargin
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        font.pixelSize: Theme.fontSizeLarge
                        color: Theme.highlightColor
                        text: app.waiting ? "Switching Home…" : app.enhanced ? "Enhanced Home" :
                              app.original ? "Original Home" : app.legacy ? "Earlier Home version" : "Custom Home"
                    }
                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: page.width - 2*Theme.horizontalPageMargin
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        font.pixelSize: Theme.fontSizeSmall
                        text: app.errorMessage || (app.waiting ? "Return to Home to see your shortcuts." :
                              app.enhanced ? "Hold and drag a shortcut to move it. Swipe up for more. Choose Config to add or rename apps." :
                              app.original || app.legacy ? "Keep your apps and add more shortcuts, icons and custom labels." :
                              "A different launcher is active. Your setup has been left alone.")
                    }
                    Button {
                        id: switchButton
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: page.width - 2*Theme.horizontalPageMargin
                        enabled: !app.waiting
                        visible: app.original || app.enhanced || app.legacy
                        text: app.enhanced ? "Restore original Home" : "Enable 8020 Home"
                        onClicked: app.changeView()
                    }
                    Label {
                        anchors.horizontalCenter: parent.horizontalCenter
                        width: page.width - 2*Theme.horizontalPageMargin
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.Wrap
                        font.pixelSize: Theme.fontSizeExtraSmall
                        color: Theme.secondaryColor
                        text: "Your shortcut names and icon preference are saved on this phone."
                    }
                }
                VerticalScrollDecorator {}
            }
        }
    }
}
