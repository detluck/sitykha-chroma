import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: window
    title: "Sitykha-Chroma Studio"
    visible: true
    width: 960
    height: 640
    minimumWidth: 900
    minimumHeight: 600
    color: mochaBase

    // --- Catppuccin Mocha Palette ---
    readonly property color mochaBase: "#1e1e2e"
    readonly property color mochaMantle: "#181825"
    readonly property color mochaCrust: "#11111b"
    readonly property color mochaSurface0: "#313244"
    readonly property color mochaSurface1: "#45475a"
    readonly property color mochaSurface2: "#585b70"
    readonly property color mochaOverlay0: "#6c7086"
    readonly property color mochaOverlay1: "#7f849c"
    readonly property color mochaOverlay2: "#9399b2"
    readonly property color mochaText: "#cdd6f4"
    readonly property color mochaSubtext0: "#a6adc8"
    readonly property color mochaSubtext1: "#bac2de"
    readonly property color mochaLavender: "#b4befe"
    readonly property color mochaBlue: "#89b4fa"
    readonly property color mochaTeal: "#94e2d5"
    readonly property color mochaGreen: "#a6e3a1"
    readonly property color mochaYellow: "#f9e2af"
    readonly property color mochaPeach: "#fab387"
    readonly property color mochaRed: "#f38ba8"
    readonly property color mochaMauve: "#cba6f7"
    readonly property color mochaPink: "#f5c2e7"

    // --- Inline Key Component for Programmatic Keyboard Preview ---
    component Key : Rectangle {
        id: keyItem
        property string text: ""
        property real weight: 1.0

        Layout.fillWidth: true
        Layout.preferredWidth: 32 * weight
        Layout.preferredHeight: 32
        radius: 6
        color: mochaSurface0
        border.color: Qt.rgba(currentR/255.0, currentG/255.0, currentB/255.0, 0.45 * (currentBrightness/255.0))
        border.width: 1.5

        Rectangle {
            anchors.fill: parent
            anchors.margins: 2
            radius: 4
            color: Qt.rgba(currentR/255.0, currentG/255.0, currentB/255.0, 0.12 * (currentBrightness/255.0))

            Behavior on color { ColorAnimation { duration: 100 } }
        }

        Label {
            text: keyItem.text
            anchors.centerIn: parent
            color: currentBrightness > 30 ? mochaText : mochaSubtext0
            font.pixelSize: text.length > 3 ? 9 : 11
            font.bold: true
            font.family: "Outfit, Inter, sans-serif"
        }

        Behavior on border.color { ColorAnimation { duration: 100 } }
    }

    // --- Central Application State ---
    property int currentR: 255
    property int currentG: 255
    property int currentB: 255
    property int currentBrightness: 100

    // Initialize values from C++ backend on startup
    Component.onCompleted: {
        currentR = ChromaCore.getKeyboardColorR();
        currentG = ChromaCore.getKeyboardColorG();
        currentB = ChromaCore.getKeyboardColorB();
        currentBrightness = ChromaCore.getKeyboardBrightness();

        // Sync color picker to starting color
        colorPicker.color = Qt.rgba(currentR / 255.0, currentG / 255.0, currentB / 255.0, 1.0);
    }

    // Call C++ backend when properties change
    onCurrentRChanged: updateKeyboardColor()
    onCurrentGChanged: updateKeyboardColor()
    onCurrentBChanged: updateKeyboardColor()
    onCurrentBrightnessChanged: updateKeyboardBrightness()

    function updateKeyboardColor() {
        ChromaCore.setKeyboardColor(currentR, currentG, currentB);
    }

    function updateKeyboardBrightness() {
        ChromaCore.setKeyboardBrightness(currentBrightness);
    }

    // --- Layout Structure ---

    // Left Sidebar: Device Manager
    Rectangle {
        id: sidebar
        width: 240
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        color: mochaMantle

        Rectangle {
            width: 1
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            color: mochaSurface0
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 24

            // App Brand Header
            ColumnLayout {
                spacing: 4
                Layout.fillWidth: true

                RowLayout {
                    spacing: 8

                    // Procedural Keyboard Brand Icon
                    Rectangle {
                        width: 20
                        height: 14
                        radius: 2
                        color: mochaMauve
                        Layout.alignment: Qt.AlignVCenter

                        Row {
                            anchors.centerIn: parent
                            spacing: 2
                            Rectangle {
                                width: 3
                                height: 3
                                radius: 0.5
                                color: mochaMantle
                            }
                            Rectangle {
                                width: 3
                                height: 3
                                radius: 0.5
                                color: mochaMantle
                            }
                            Rectangle {
                                width: 3
                                height: 3
                                radius: 0.5
                                color: mochaMantle
                            }
                        }
                    }

                    Label {
                        text: "ChromaCore"
                        color: mochaText
                        font.bold: true
                        font.pixelSize: 18
                        font.family: "Outfit, Inter, sans-serif"
                    }
                }

                Label {
                    text: "HARDWARE STUDIO"
                    color: mochaOverlay1
                    font.bold: true
                    font.pixelSize: 9
                    font.family: "Outfit, Inter, sans-serif"
                    Layout.leftMargin: 2
                }
            }

            // Devices Section
            Label {
                text: "DEVICES"
                color: mochaOverlay0
                font.bold: true
                font.pixelSize: 10
                font.family: "Outfit, Inter, sans-serif"
                Layout.fillWidth: true
            }

            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignTop
                spacing: 10

                // Device 1: Keyboard (Selected/Active)
                Rectangle {
                    Layout.fillWidth: true
                    height: 52
                    radius: 8
                    color: mochaSurface0
                    border.color: mochaMauve
                    border.width: 1.5

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        // Mini Device Icon
                        Rectangle {
                            width: 28
                            height: 28
                            radius: 6
                            color: mochaBase
                            Layout.alignment: Qt.AlignVCenter

                            Text {
                                text: "⌨"
                                anchors.centerIn: parent
                                color: mochaMauve
                                font.pixelSize: 16
                            }
                        }

                        ColumnLayout {
                            spacing: 2
                            Layout.alignment: Qt.AlignVCenter

                            Label {
                                text: "Gaming Keyboard"
                                color: mochaText
                                font.bold: true
                                font.pixelSize: 13
                                font.family: "Outfit, Inter, sans-serif"
                            }
                            RowLayout {
                                spacing: 4
                                Rectangle {
                                    width: 6
                                    height: 6
                                    radius: 3
                                    color: mochaGreen
                                    Layout.alignment: Qt.AlignVCenter
                                }
                                Label {
                                    text: "Connected"
                                    color: mochaGreen
                                    font.pixelSize: 10
                                    font.family: "Outfit, Inter, sans-serif"
                                }
                            }
                        }
                    }
                }

                // Device 2: Mouse (Unavailable)
                Rectangle {
                    Layout.fillWidth: true
                    height: 52
                    radius: 8
                    color: "transparent"
                    opacity: 0.35

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        Rectangle {
                            width: 28
                            height: 28
                            radius: 6
                            color: mochaSurface0
                            Layout.alignment: Qt.AlignVCenter

                            Text {
                                text: "🖱"
                                anchors.centerIn: parent
                                color: mochaSubtext0
                                font.pixelSize: 14
                            }
                        }

                        ColumnLayout {
                            spacing: 2
                            Layout.alignment: Qt.AlignVCenter

                            Label {
                                text: "Gaming Mouse"
                                color: mochaText
                                font.bold: true
                                font.pixelSize: 13
                                font.family: "Outfit, Inter, sans-serif"
                            }
                            Label {
                                text: "Unavailable"
                                color: mochaOverlay1
                                font.pixelSize: 10
                                font.family: "Outfit, Inter, sans-serif"
                            }
                        }
                    }
                }

                // Device 3: Headset (Unavailable)
                Rectangle {
                    Layout.fillWidth: true
                    height: 52
                    radius: 8
                    color: "transparent"
                    opacity: 0.35

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 12
                        spacing: 12

                        Rectangle {
                            width: 28
                            height: 28
                            radius: 6
                            color: mochaSurface0
                            Layout.alignment: Qt.AlignVCenter

                            Text {
                                text: "🎧"
                                anchors.centerIn: parent
                                color: mochaSubtext0
                                font.pixelSize: 14
                            }
                        }

                        ColumnLayout {
                            spacing: 2
                            Layout.alignment: Qt.AlignVCenter

                            Label {
                                text: "Chroma Headset"
                                color: mochaText
                                font.bold: true
                                font.pixelSize: 13
                                font.family: "Outfit, Inter, sans-serif"
                            }
                            Label {
                                text: "Unavailable"
                                color: mochaOverlay1
                                font.pixelSize: 10
                                font.family: "Outfit, Inter, sans-serif"
                            }
                        }
                    }
                }
            }
        }
    }

    // Right Side: Main Control Interface
    Item {
        id: mainContent
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.left: sidebar.right
        anchors.right: parent.right

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 20

            // Header Section
            ColumnLayout {
                spacing: 4
                Layout.fillWidth: true

                Label {
                    text: "Keyboard Backlight Settings"
                    color: mochaText
                    font.bold: true
                    font.pixelSize: 22
                    font.family: "Outfit, Inter, sans-serif"
                }
                Label {
                    text: "Customize the active RGB lighting color and master brightness level."
                    color: mochaSubtext0
                    font.pixelSize: 13
                    font.family: "Outfit, Inter, sans-serif"
                }
            }

            // Keyboard Preview Card (with live backlight rendering)
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 260
                radius: 12
                color: mochaMantle
                border.color: mochaSurface0
                border.width: 1
                clip: true

                // Subtle Glowing background behind keyboard layout
                Rectangle {
                    anchors.centerIn: parent
                    width: keyboardLayout.width + 24
                    height: keyboardLayout.height + 24
                    radius: 16
                    color: Qt.rgba(currentR / 255.0, currentG / 255.0, currentB / 255.0, 1.0)
                    opacity: 0.08 * (currentBrightness / 255.0)

                    Behavior on color {
                        ColorAnimation {
                            duration: 150
                        }
                    }
                }

                // Keyboard Layout Container
                ColumnLayout {
                    id: keyboardLayout
                    anchors.centerIn: parent
                    width: parent.width * 0.92
                    spacing: 4

                    // Row 1
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Key { text: "Esc" }
                        Key { text: "1" }
                        Key { text: "2" }
                        Key { text: "3" }
                        Key { text: "4" }
                        Key { text: "5" }
                        Key { text: "6" }
                        Key { text: "7" }
                        Key { text: "8" }
                        Key { text: "9" }
                        Key { text: "0" }
                        Key { text: "-" }
                        Key { text: "=" }
                        Key { text: "Backspace"; weight: 2.0 }
                    }

                    // Row 2
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Key { text: "Tab"; weight: 1.5 }
                        Key { text: "Q" }
                        Key { text: "W" }
                        Key { text: "E" }
                        Key { text: "R" }
                        Key { text: "T" }
                        Key { text: "Y" }
                        Key { text: "U" }
                        Key { text: "I" }
                        Key { text: "O" }
                        Key { text: "P" }
                        Key { text: "[" }
                        Key { text: "]" }
                        Key { text: "\\"; weight: 1.5 }
                    }

                    // Row 3
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Key { text: "Caps"; weight: 1.8 }
                        Key { text: "A" }
                        Key { text: "S" }
                        Key { text: "D" }
                        Key { text: "F" }
                        Key { text: "G" }
                        Key { text: "H" }
                        Key { text: "J" }
                        Key { text: "K" }
                        Key { text: "L" }
                        Key { text: ";" }
                        Key { text: "'" }
                        Key { text: "Enter"; weight: 2.2 }
                    }

                    // Row 4
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Key { text: "Shift"; weight: 2.3 }
                        Key { text: "Z" }
                        Key { text: "X" }
                        Key { text: "C" }
                        Key { text: "V" }
                        Key { text: "B" }
                        Key { text: "N" }
                        Key { text: "M" }
                        Key { text: "," }
                        Key { text: "." }
                        Key { text: "/" }
                        Key { text: "Shift"; weight: 2.7 }
                    }

                    // Row 5
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        Key { text: "Ctrl"; weight: 1.25 }
                        Key { text: "Win"; weight: 1.25 }
                        Key { text: "Alt"; weight: 1.25 }
                        Key { text: ""; weight: 7.5 }
                        Key { text: "Alt"; weight: 1.25 }
                        Key { text: "Fn"; weight: 1.25 }
                        Key { text: "Ctrl"; weight: 1.25 }
                    }
                }
            }

            // Bottom Controls Grid
            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 20

                // Card 1: Color Picker & Manual Values
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 420
                    radius: 12
                    color: mochaMantle
                    border.color: mochaSurface0
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 12

                        Label {
                            text: "LIGHTING COLOR"
                            color: mochaLavender
                            font.bold: true
                            font.pixelSize: 11
                            font.family: "Outfit, Inter, sans-serif"
                            font.letterSpacing: 1.0
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            spacing: 20

                            // HSV Picker Component
                            ColorPicker {
                                id: colorPicker
                                Layout.preferredWidth: 200
                                Layout.preferredHeight: 185

                                onColorChanged: {
                                    var rVal = Math.round(color.r * 255);
                                    var gVal = Math.round(color.g * 255);
                                    var bVal = Math.round(color.b * 255);

                                    if (currentR !== rVal)
                                        currentR = rVal;
                                    if (currentG !== gVal)
                                        currentG = gVal;
                                    if (currentB !== bVal)
                                        currentB = bVal;
                                }
                            }

                            // Manual RGB Input Fields
                            ColumnLayout {
                                spacing: 10
                                Layout.alignment: Qt.AlignVCenter
                                Layout.fillWidth: true

                                // Red Input Row
                                ColumnLayout {
                                    spacing: 4
                                    Layout.fillWidth: true
                                    Label {
                                        text: "Red Channel"
                                        color: mochaRed
                                        font.bold: true
                                        font.pixelSize: 11
                                    }
                                    TextField {
                                        id: rInput
                                        text: currentR.toString()
                                        selectByMouse: true
                                        horizontalAlignment: Text.AlignHCenter
                                        color: mochaText
                                        font.bold: true
                                        validator: IntValidator {
                                            bottom: 0
                                            top: 255
                                        }
                                        Layout.fillWidth: true

                                        background: Rectangle {
                                            implicitHeight: 32
                                            color: rInput.activeFocus ? mochaSurface1 : mochaSurface0
                                            border.color: rInput.activeFocus ? mochaRed : "transparent"
                                            border.width: 1.5
                                            radius: 6
                                        }

                                        onTextEdited: {
                                            var val = parseInt(text);
                                            if (!isNaN(val)) {
                                                currentR = val;
                                                colorPicker.color = Qt.rgba(currentR / 255.0, currentG / 255.0, currentB / 255.0, 1.0);
                                            }
                                        }
                                    }
                                }

                                // Green Input Row
                                ColumnLayout {
                                    spacing: 4
                                    Layout.fillWidth: true
                                    Label {
                                        text: "Green Channel"
                                        color: mochaGreen
                                        font.bold: true
                                        font.pixelSize: 11
                                    }
                                    TextField {
                                        id: gInput
                                        text: currentG.toString()
                                        selectByMouse: true
                                        horizontalAlignment: Text.AlignHCenter
                                        color: mochaText
                                        font.bold: true
                                        validator: IntValidator {
                                            bottom: 0
                                            top: 255
                                        }
                                        Layout.fillWidth: true

                                        background: Rectangle {
                                            implicitHeight: 32
                                            color: gInput.activeFocus ? mochaSurface1 : mochaSurface0
                                            border.color: gInput.activeFocus ? mochaGreen : "transparent"
                                            border.width: 1.5
                                            radius: 6
                                        }

                                        onTextEdited: {
                                            var val = parseInt(text);
                                            if (!isNaN(val)) {
                                                currentG = val;
                                                colorPicker.color = Qt.rgba(currentR / 255.0, currentG / 255.0, currentB / 255.0, 1.0);
                                            }
                                        }
                                    }
                                }

                                // Blue Input Row
                                ColumnLayout {
                                    spacing: 4
                                    Layout.fillWidth: true
                                    Label {
                                        text: "Blue Channel"
                                        color: mochaBlue
                                        font.bold: true
                                        font.pixelSize: 11
                                    }
                                    TextField {
                                        id: bInput
                                        text: currentB.toString()
                                        selectByMouse: true
                                        horizontalAlignment: Text.AlignHCenter
                                        color: mochaText
                                        font.bold: true
                                        validator: IntValidator {
                                            bottom: 0
                                            top: 255
                                        }
                                        Layout.fillWidth: true

                                        background: Rectangle {
                                            implicitHeight: 32
                                            color: bInput.activeFocus ? mochaSurface1 : mochaSurface0
                                            border.color: bInput.activeFocus ? mochaBlue : "transparent"
                                            border.width: 1.5
                                            radius: 6
                                        }

                                        onTextEdited: {
                                            var val = parseInt(text);
                                            if (!isNaN(val)) {
                                                currentB = val;
                                                colorPicker.color = Qt.rgba(currentR / 255.0, currentG / 255.0, currentB / 255.0, 1.0);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }

                // Card 2: Brightness vertical slider & input
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 150
                    radius: 12
                    color: mochaMantle
                    border.color: mochaSurface0
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 16
                        spacing: 12

                        Label {
                            text: "BRIGHTNESS"
                            color: mochaLavender
                            font.bold: true
                            font.pixelSize: 11
                            font.family: "Outfit, Inter, sans-serif"
                            font.letterSpacing: 1.0
                            Layout.alignment: Qt.AlignLeft
                        }

                        // Vertical Slider with Sun/Moon Icons
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            spacing: 16

                            // Vertical Slider Track Column
                            ColumnLayout {
                                Layout.fillHeight: true
                                Layout.alignment: Qt.AlignHCenter
                                spacing: 8

                                // Custom procedural sun icon (Max brightness)
                                Item {
                                    width: 22
                                    height: 22
                                    Layout.alignment: Qt.AlignHCenter

                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: 8
                                        height: 8
                                        radius: 4
                                        color: currentBrightness > 150 ? mochaYellow : mochaOverlay1
                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                            }
                                        }
                                    }

                                    Repeater {
                                        model: 8
                                        Rectangle {
                                            anchors.centerIn: parent
                                            width: 2
                                            height: 4
                                            radius: 1
                                            color: currentBrightness > 150 ? mochaYellow : mochaOverlay1
                                            Behavior on color {
                                                ColorAnimation {
                                                    duration: 150
                                                }
                                            }
                                            transform: [
                                                Translate {
                                                    y: -7
                                                },
                                                Rotation {
                                                    angle: index * 45
                                                    origin.x: 1
                                                    origin.y: 2
                                                }
                                            ]
                                        }
                                    }
                                }

                                // QML vertical slider
                                Slider {
                                    id: brightSlider
                                    orientation: Qt.Vertical
                                    Layout.fillHeight: true
                                    Layout.alignment: Qt.AlignHCenter
                                    from: 0
                                    to: 255
                                    value: currentBrightness

                                    background: Rectangle {
                                        implicitWidth: 6
                                        implicitHeight: 120
                                        x: brightSlider.leftPadding + brightSlider.availableWidth / 2 - width / 2
                                        y: brightSlider.topPadding
                                        width: 6
                                        height: brightSlider.availableHeight
                                        radius: 3
                                        color: mochaSurface0

                                        Rectangle {
                                            width: parent.width
                                            height: (1.0 - brightSlider.visualPosition) * parent.height
                                            anchors.bottom: parent.bottom
                                            color: mochaMauve
                                            radius: 3
                                        }
                                    }

                                    handle: Rectangle {
                                        x: brightSlider.leftPadding + brightSlider.availableWidth / 2 - width / 2
                                        y: brightSlider.topPadding + brightSlider.visualPosition * (brightSlider.availableHeight - height)
                                        implicitWidth: 16
                                        implicitHeight: 16
                                        radius: 8
                                        color: brightSlider.pressed ? mochaLavender : mochaMauve
                                        border.color: mochaBase
                                        border.width: 2

                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 100
                                            }
                                        }
                                    }

                                    onMoved: {
                                        currentBrightness = Math.round(value);
                                    }
                                }

                                // Custom procedural moon icon (Min brightness / Off)
                                Item {
                                    width: 22
                                    height: 22
                                    Layout.alignment: Qt.AlignHCenter

                                    Rectangle {
                                        anchors.centerIn: parent
                                        width: 10
                                        height: 10
                                        radius: 5
                                        color: currentBrightness <= 50 ? mochaLavender : mochaOverlay1
                                        Behavior on color {
                                            ColorAnimation {
                                                duration: 150
                                            }
                                        }

                                        Rectangle {
                                            x: 3
                                            y: -1
                                            width: 9
                                            height: 9
                                            radius: 4.5
                                            color: mochaMantle
                                        }
                                    }
                                }
                            }

                            // Brightness Value Display and Field
                            ColumnLayout {
                                spacing: 6
                                Layout.alignment: Qt.AlignVCenter
                                Layout.fillWidth: true

                                Label {
                                    text: "Level"
                                    color: mochaOverlay2
                                    font.bold: true
                                    font.pixelSize: 11
                                    Layout.alignment: Qt.AlignHCenter
                                }

                                TextField {
                                    id: brightInput
                                    text: currentBrightness.toString()
                                    selectByMouse: true
                                    horizontalAlignment: Text.AlignHCenter
                                    color: mochaText
                                    font.bold: true
                                    validator: IntValidator {
                                        bottom: 0
                                        top: 255
                                    }
                                    Layout.preferredWidth: 70
                                    Layout.alignment: Qt.AlignHCenter

                                    background: Rectangle {
                                        implicitHeight: 32
                                        color: brightInput.activeFocus ? mochaSurface1 : mochaSurface0
                                        border.color: brightInput.activeFocus ? mochaMauve : "transparent"
                                        border.width: 1.5
                                        radius: 6
                                    }

                                    onTextEdited: {
                                        var val = parseInt(text);
                                        if (!isNaN(val)) {
                                            currentBrightness = val;
                                        }
                                    }
                                }

                                Label {
                                    text: "0 - 255"
                                    color: mochaOverlay0
                                    font.pixelSize: 10
                                    Layout.alignment: Qt.AlignHCenter
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
