import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import qs.components
import qs.theme

// Month calendar popup (Monday first), anchored under the clock.
PopupWindow {
  id: popup

  property int year: new Date().getFullYear()
  property int month: new Date().getMonth()
  property var today: new Date()

  function open() {
    const d = new Date();
    today = d;
    year = d.getFullYear();
    month = d.getMonth();
    visible = true;
  }
  function shift(n) {
    const d = new Date(year, month + n, 1);
    year = d.getFullYear();
    month = d.getMonth();
  }

  // 42 cells; each is a Date.
  readonly property var cells: {
    const first = new Date(year, month, 1);
    const offset = (first.getDay() + 6) % 7;
    const out = [];
    for (let i = 0; i < 42; i++) out.push(new Date(year, month, 1 - offset + i));
    return out;
  }

  color: "transparent"
  implicitWidth: 280
  implicitHeight: box.implicitHeight

  HyprlandFocusGrab {
    active: popup.visible
    windows: [popup]
    onCleared: popup.visible = false
  }

  Rectangle {
    id: box
    anchors.fill: parent
    radius: 16
    color: Theme.pillBg
    implicitHeight: col.implicitHeight + 2 * Theme.gap * 2

    Keys.onEscapePressed: popup.visible = false
    focus: popup.visible

    ColumnLayout {
      id: col
      anchors { fill: parent; margins: Theme.gap * 2 }
      spacing: Theme.gap

      RowLayout {
        Layout.fillWidth: true

        Label {
          text: "‹"
          color: Theme.accent
          font.pixelSize: Theme.fontSize + 6
          MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: popup.shift(-1) }
        }
        Label {
          Layout.fillWidth: true
          horizontalAlignment: Text.AlignHCenter
          text: Qt.formatDate(new Date(popup.year, popup.month, 1), "MMMM yyyy")
          MouseArea { anchors.fill: parent; onClicked: popup.open() }
        }
        Label {
          text: "›"
          color: Theme.accent
          font.pixelSize: Theme.fontSize + 6
          MouseArea { anchors.fill: parent; anchors.margins: -6; onClicked: popup.shift(1) }
        }
      }

      GridLayout {
        Layout.fillWidth: true
        columns: 7
        columnSpacing: 0
        rowSpacing: 2

        Repeater {
          model: ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"]
          Label {
            required property string modelData
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            text: modelData
            color: Theme.subtext
          }
        }

        Repeater {
          model: popup.cells
          Item {
            id: cell
            required property var modelData
            readonly property bool inMonth: modelData.getMonth() === popup.month
            readonly property bool isToday: modelData.getFullYear() === popup.today.getFullYear()
              && modelData.getMonth() === popup.today.getMonth()
              && modelData.getDate() === popup.today.getDate()
            Layout.fillWidth: true
            implicitHeight: 28

            Rectangle {
              anchors.centerIn: parent
              width: 28; height: 28; radius: 14
              color: Theme.accent
              visible: cell.isToday
            }
            Label {
              anchors.centerIn: parent
              text: cell.modelData.getDate()
              color: cell.isToday ? Theme.pillBg : cell.inMonth ? Theme.fg : Theme.dim
            }
          }
        }
      }
    }
  }
}
