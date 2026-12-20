pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Services.Notifications

// Owns org.freedesktop.Notifications. Every incoming notification is tracked
// and stays in `list` until it is dismissed or expires.
Singleton {
  readonly property alias list: server.trackedNotifications

  // Send a notification through the D-Bus server (ours, or whichever owns it).
  // urgency: "low" | "normal" | "critical".
  function send(summary, body, urgency, app) {
    Quickshell.execDetached(["notify-send", "-u", urgency || "normal",
      "-a", app || "quickshell", summary, body || ""]);
  }

  NotificationServer {
    id: server
    bodySupported: true
    bodyMarkupSupported: true
    actionsSupported: true
    imageSupported: true

    onNotification: n => n.tracked = true
  }
}
