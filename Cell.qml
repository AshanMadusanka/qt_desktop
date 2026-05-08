import QtQuick

Item{
 id:container
 property alias cellColor: rectangle.color
 signal clicked(cellColor:color)

 width:50; height:25

 Rectangle{
    id:rectangle
    anchors.fill:parent
    border.color:"white"


    MouseArea{
        anchors.fill:parent
        onClicked:container.clicked(container.cellColor)
    }
 }

}