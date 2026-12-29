    // Stock Settings owns slots 1–5. Keep slot six compatible and store the remainder as a list.
    ConfigurationValue {
        id: extra
        key: "/desktop/feature-commodore/shortcuts/sixth"
        defaultValue: ""
        onValueChanged: if (view && !saving) view._rebuild()
    }
    ConfigurationValue {
        id: names
        key: "/desktop/feature-commodore/shortcuts/labels"
        defaultValue: "{}"
    }
    ConfigurationValue {
        id: icons
        key: "/desktop/feature-commodore/shortcuts/icons"
        defaultValue: true
    }
    ConfigurationValue {
        id: developerMode
        key: "/sailfish/developermode/enabled"
        defaultValue: false
    }
    ConfigurationValue {
        id: loaded
        key: "/desktop/feature-commodore/shortcuts/loaded"
        defaultValue: ""
    }
    ConfigurationValue {
        id: more
        key: "/desktop/feature-commodore/shortcuts/more"
        defaultValue: "[]"
        onValueChanged: if (view && !saving) view._rebuild()
    }
    property bool saving: false

    // The launcher model often arrives after the first frame. Poll only during startup.
    Timer {
        interval: 200
        running: true
        repeat: true
        property int retries: 0
        onTriggered: {
            if (view.count > 0 && view.currentItem) {
                loaded.value = "v2:" + view.count
                stop()
            } else if (++retries >= 95) stop()
        }
    }
    readonly property bool showIcons: icons.value
    readonly property int appIconSize: Math.max(18, Math.min(46, Math.floor(view.rowHeight * 0.68)))
    readonly property int iconSpace: showIcons ? appIconSize + 16 : 0
    readonly property int groupWidth: Math.min(Math.round(width * 0.77), Math.round(8.4 * entryFontSize) + iconSpace)
    readonly property int leftEdge: Math.round((width-groupWidth)/2)

    function combined() {
        var paths = []
        var stock = homeApplications.value || []
        for (var i=0; i<stock.length && i<5; ++i) paths.push(stock[i])
        if (extra.value) paths.push(extra.value)
        try {
            var tail = JSON.parse(more.value)
            if (Array.isArray(tail)) paths = paths.concat(tail)
        } catch (e) {}
        return paths
    }
    function resolveRows() {
        var paths = combined(), src = applicationSource
        if (!src || !paths.length) return HomeApplications.resolve([], src)
        // Resolve in two linear passes. The stock resolver limits explicit paths to five.
        var byPath = Object.create(null), result = []
        for (var i=0; i<src.itemCount; ++i) {
            var app = src.get(i)
            if (app && !app.isBlacklisted) byPath[app.filePath] = app
        }
        for (var j=0; j<paths.length; ++j) {
            var path = paths[j]
            if (typeof path === "string" && byPath[path]) {
                result.push(byPath[path])
                delete byPath[path]
            }
        }
        return result.length ? result : HomeApplications.resolve([], src)
    }
    function aliases() {
        try { return JSON.parse(names.value) || {} } catch (e) { return {} }
    }
    function displayName(app) {
        return aliases()[app.filePath] || app.title
    }
    function currentPaths() {
        var rows = []
        for (var i=0; i<view.items.length; ++i) rows.push(view.items[i].item.filePath)
        return rows
    }
    function setPaths(paths, selected) {
        if (!paths.length) return
        saving = true
        try {
            more.value = JSON.stringify(paths.slice(6))
            extra.value = paths[5] || ""
            homeApplications.value = paths.slice(0, 5)
        } finally { saving = false }
        view._rebuild()
        view.currentIndex = Math.max(0, Math.min(selected,view.count-1))
        view.positionViewAtIndex(view.currentIndex, ListView.Contain)
    }
