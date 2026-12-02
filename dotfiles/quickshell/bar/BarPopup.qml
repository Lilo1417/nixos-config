import QtQuick
import Quickshell
import qs.modules.services

PopupWindow {
    id: root

    required property Item anchorItem
    property Component content
    property bool panelOpen: false

    anchor.item: anchorItem
    anchor.rect.x: (anchorItem.width - implicitWidth) / 2
    anchor.rect.y: anchorItem.height + 8

    implicitWidth: loader.item ? loader.item.implicitWidth : 1
    implicitHeight: loader.item? loader.item.implicitHeight : 1
    visible: panelOpen
    height: implicitHeight
    width: implicitWidth

    // implicitWidth: loader.item ? loader.item.implicitWidth : 0
    // implicitHeight: loader.item ? loader.item.implicitHeight : 0
    color: "transparent"


    Loader {
        id: loader
        active: true
        sourceComponent: root.content
        onLoaded: {
            root.width = item.implicitWidth
            root.height = item.implicitHeight
            item.width = Qt.binding(function() { return root.width })
            item.height = Qt.binding(function() { return root.height})
        }
    }
}
