import QtQuick
import Qt.labs.folderlistmodel



Image {
    FolderListModel {
       id: bgFolder
       folder: Qt.resolvedUrl("images")
       nameFilters: ["*.png", "*.jpg", "*.jpeg"]
    }
    property int bgIndex: 0
   anchors.fill: parent
   fillMode: Image.PreserveAspectCrop
   source: bgFolder.count > 0 ? bgFolder.get(bgIndex, "fileUrl") : "" 

   MouseArea {
       anchors.fill: parent
       onClicked: parent.bgIndex = (parent.bgIndex + 1) % Math.max(bgFolder.count, 1)
   }
}
