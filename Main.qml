import QtQuick
import QtQuick.Controls

Window {
    id:page
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    // 1. Declare a property to hold the counter value
    property int clickCount: 0

    Button {
        // 2. Bind the text to display the current counter value
        text: qsTr("Clicked %1 times").arg(clickCount)
        x:100
        y:50
        onClicked: {
            // 3. Increment the counter when the button is clicked
            clickCount++
            console.log("Button clicked! Current count: " + clickCount)
        }
    }

    Button {
        // 2. Bind the text to display the current counter value
        text: qsTr("Clicked %1 times").arg(clickCount)
        x:250
        y:50
        onClicked: {
            // 3. Increment the counter when the button is clicked
            clickCount--
            console.log("Button clicked! Current count: " + clickCount)
        }
    }

    Text {
        id:text
        text: qsTr("Hello from QML: %1").arg(clickCount)
        color: "#FF5733"
        font.pointSize: 20
        y:200
        anchors.horizontalCenter: parent.horizontalCenter
      
    }

        Grid {
        id: colorPicker
        x: 4;
        y:400;
        rows: 2; columns: 3; spacing: 3

        Cell { cellColor: "red"; onClicked: text.color = cellColor }
        Cell { cellColor: "green"; onClicked: text.color = cellColor }
        Cell { cellColor: "blue"; onClicked: text.color = cellColor }
        Cell { cellColor: "yellow"; onClicked: text.color = cellColor }
        Cell { cellColor: "steelblue"; onClicked: text.color = cellColor }
        Cell { cellColor: "black"; onClicked: text.color = cellColor }
    }
}
