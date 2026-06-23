import QtQuick 2.15
import QtQuick.Controls 2.15

Window {
    title: "ChromaCore"
    visible: true
    width: 300
    height: 100

    Button {
        text: "Make it Red!"
        onClicked: {
            ChromaCore.setKeyboardColor(234, 450, 0);
        }
    }
}
