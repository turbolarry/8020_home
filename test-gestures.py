"""Exercise real Qt Quick flick/hold handling with only synthetic app data (PyQt5)."""
from pathlib import Path
import os
os.environ.setdefault('QT_QPA_PLATFORM', 'offscreen')
os.environ.setdefault('QT_QUICK_BACKEND', 'software')
from PyQt5.QtCore import QUrl, Qt, QPoint
from PyQt5.QtGui import QGuiApplication
from PyQt5.QtQuick import QQuickView
from PyQt5.QtQml import QQmlComponent
from PyQt5.QtTest import QTest

app = QGuiApplication([])
src = Path(__file__).resolve().parent
view = QQuickView()
engine = view.engine()
comp = QQmlComponent(engine)
gesture = (src/'reorder.inc').read_text().replace('Theme.primaryColor', '"white"').replace(
    'Native.LauncherIcon {', 'Item { property int size; property string icon')
logic = (src/'shortcuts.inc').read_text()
logic = logic[logic.index('    // The launcher model'):].replace('HomeApplications.resolve([], src)', '[]')
qml = '''import QtQuick 2.6
Item {
    id: root
    width: 480; height: 480
    property int entryFontSize: 30
    property string entryFontFamily: "sans-serif"
    property int clicks: 0
    property int launched: -1
    property bool saving: false
    property var applicationSource: null
    property var homeApplications: ({value: []})
    property var extra: ({value: ""})
    property var more: ({value: "[]"})
    property var names: ({value: "{}"})
    property var icons: ({value: true})
    property var loaded: ({value: ""})
    property bool holding: touch.arranging
    property real scroll: view.contentY
    function activateCurrent() { clicks++; launched = view.currentIndex }
    function order() { return currentPaths().join(",") }
    function ready() { return loaded.value }
    function populate(n) {
        var data = [], paths = []
        for (var i=0; i<n; ++i) {
            paths.push("p"+i)
            data.push({filePath:"p"+i,title:"App "+i,iconId:""})
        }
        applicationSource = {itemCount:n, get:function(i){return data[i]}}
        setPaths(paths,0)
    }
    function reload() { view._rebuild() }
    function top() { view.cancelFlick(); view.positionViewAtBeginning() }
''' + logic + '''
    ListView {
        id: view
        anchors.fill: parent
        property var items: []
        property int rowHeight: 80
        clip: true
        interactive: count * rowHeight > height && !touch.arranging
        boundsBehavior: Flickable.StopAtBounds
        function _rebuild() {
            touch.cancelMove()
            var rows = root.resolveRows()
            for (var i=0; i<rows.length; ++i) rows[i] = {item:rows[i]}
            items = rows
            model = rows
        }
        delegate: Item { width: view.width; height: view.rowHeight }
''' + gesture + '''
    }
}
'''
url=QUrl('qrc:/Test.qml')
comp.setData(qml.encode(),url)
assert comp.isReady(),comp.errorString()
root=comp.create()
view.setContent(url,comp,root)
view.setPosition(-2000, -2000)
view.show()
wait=QTest.qWait
at=lambda y: QPoint(215,y)
press=lambda y: QTest.mousePress(view, Qt.LeftButton, Qt.NoModifier, at(y))
move=lambda y: QTest.mouseMove(view, at(y), 18)
release=lambda y: QTest.mouseRelease(view, Qt.LeftButton, Qt.NoModifier, at(y))
wait(1150)
assert root.ready() == ''
root.populate(18)
wait(330)
assert root.ready() == 'v2:18', root.ready()
expected=['p'+str(i) for i in range(18)]
def verify():
    assert root.order().split(',') == expected,root.order()
    assert root.property('clicks') == 1
press(120); release(120)
assert root.property('launched')==1
press(120); wait(950)
assert root.property('holding')
move(285); wait(45); release(285); wait(140)
expected.insert(3,expected.pop(1))
verify()
root.reload(); wait(100); verify()
press(320)
for y in range(305,81,-15): move(y)
release(81); wait(160)
assert root.property('scroll') > 0
verify()
root.top(); wait(150)
press(40); wait(950); move(475)
for step in range(40):
    if root.property('scroll') >= 960: break
    wait(100)
release(475); wait(120)
expected.append(expected.pop(0))
verify()
wait(150)
press(440); wait(950); move(2)
for step in range(40):
    if root.property('scroll') <= 0: break
    wait(100)
release(2); wait(150)
expected.insert(0,expected.pop())
verify()
root.top(); wait(150)
press(125); wait(950); move(300); root.reload(); release(300); wait(120)
verify()
root.populate(5); wait(100)
press(35); wait(950); move(200); release(200); wait(140)
expected=['p1','p2','p0','p3','p4']
verify()
print('PASS delayed startup, tap, hold, persistence, flick, edge scroll, cancellation and short list')
view.close()
