import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "io.github.majidtahir1.one-line"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string helperPath: String(Qt.resolvedUrl("bin/one-line")).replace(/^file:\/\//, "")

  // "" while idle; otherwise the helper's last answer: joined, single, empty, heredoc, failed.
  property string outcome: ""
  property int joinedLines: 0

  readonly property string tooltip: {
    if (outcome === "joined") return strings.tn("tooltip.joined", joinedLines).arg(Commons.I18n.formatNumber(joinedLines))
    if (outcome === "single") return strings.t("tooltip.single")
    if (outcome === "empty") return strings.t("tooltip.empty")
    if (outcome === "heredoc") return strings.t("tooltip.heredoc")
    if (outcome === "failed") return strings.t("tooltip.failed")
    return strings.t("tooltip.idle")
  }

  function clean() {
    if (helper.running) return
    helper.command = [helperPath]
    helper.running = true
  }

  function applyResult(text) {
    var parts = String(text || "").trim().split(/\s+/)
    var known = ["joined", "single", "empty", "heredoc", "failed"]
    outcome = known.indexOf(parts[0]) >= 0 ? parts[0] : "failed"
    var lines = parseInt(parts[1], 10)
    joinedLines = outcome === "joined" && lines > 0 && lines < 100000 ? lines : 1
    settle.restart()
  }

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  Process {
    id: helper
    running: false
    command: []
    stdout: StdioCollector { waitForEnd: true; onStreamFinished: root.applyResult(String(text || "")) }
  }

  // Shows the result for a moment, then goes back to the idle icon.
  Timer {
    id: settle
    interval: 2500
    onTriggered: root.outcome = ""
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.outcome === "joined" || root.outcome === "single" ? "\u{F012C}" : "\u{F0BDF}"
    active: root.outcome === "heredoc" || root.outcome === "failed"
    tooltipText: root.tooltip
    onPressed: function(mouseButton) { root.clean() }
  }
}
