pragma Singleton
import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property alias barScreen: adapter.barScreen

    FileView {
        path: Qt.resolvedUrl("./local.json")
        watchChanges: true
        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        adapter: JsonAdapter {
            id: adapter
            property string barScreen: "DP-1" // used if local.json doesn't exist yet
        }
    }
}
