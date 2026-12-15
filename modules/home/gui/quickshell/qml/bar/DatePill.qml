import QtQuick
import Quickshell
import qs.components
import qs.theme

// Date pill; click toggles the calendar popup.
Pill {
  id: root

  // Bar window the calendar is anchored to.
  required property var window

  // Keys reach the bar surface, not the popup, until the popup is clicked.
  focus: calendar.visible
  Keys.onEscapePressed: calendar.visible = false

  SystemClock { id: clock; precision: SystemClock.Minutes }

  Label { text: ""; color: Theme.peach }
  Label { text: Qt.formatDate(clock.date, "dd/MM") }

  onClicked: calendar.visible ? calendar.visible = false : calendar.open()

  Calendar {
    id: calendar
    anchor.window: root.window
    anchor.rect.x: root.mapToItem(null, 0, 0).x + root.width / 2 - calendar.width / 2
    anchor.rect.y: root.window.height
    anchor.rect.width: calendar.width
    anchor.rect.height: 1
  }
}
