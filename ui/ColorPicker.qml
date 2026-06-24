import QtQuick
import QtQuick.Controls

Item {
    id: root
    implicitWidth: 220
    implicitHeight: 225

    property color color: "#ff0000"

    // Catppuccin Mocha Palette Colors (matching Main.qml)
    readonly property color mochaSurface0: "#313244"
    readonly property color mochaSurface1: "#45475a"
    readonly property color mochaBase: "#1e1e2e"
    readonly property color mochaMantle: "#181825"
    readonly property color mochaOverlay0: "#6c7086"
    readonly property color mochaText: "#cdd6f4"

    // Internal HSV properties
    property real hue: 0.0
    property real saturation: 1.0
    property real value: 1.0

    // Prevent feedback loops during synchronization
    property bool _updatingFromColor: false
    property bool _updatingFromHSV: false

    onColorChanged: {
        if (_updatingFromHSV) return;
        _updatingFromColor = true;
        var hsv = rgbToHsv(color.r, color.g, color.b);
        hue = hsv.h;
        saturation = hsv.s;
        value = hsv.v;
        _updatingFromColor = false;
    }

    onHueChanged: updateColor()
    onSaturationChanged: updateColor()
    onValueChanged: updateColor()

    function updateColor() {
        if (_updatingFromColor) return;
        _updatingFromHSV = true;
        color = Qt.hsva(hue, saturation, value, 1.0);
        _updatingFromHSV = false;
    }

    function rgbToHsv(r, g, b) {
        var max = Math.max(r, g, b), min = Math.min(r, g, b);
        var h = 0, s = 0, v = max;
        var d = max - min;
        s = max === 0 ? 0 : d / max;
        if (max === min) {
            h = 0; // achromatic
        } else {
            switch (max) {
                case r: h = (g - b) / d + (g < b ? 6 : 0); break;
                case g: h = (b - r) / d + 2; break;
                case b: h = (r - g) / d + 4; break;
            }
            h /= 6;
        }
        return { h: h, s: s, v: v };
    }

    Column {
        anchors.fill: parent
        spacing: 12

        // Saturation-Value box
        Rectangle {
            id: svBackground
            width: parent.width
            height: parent.height - 30
            radius: 8
            color: Qt.hsva(root.hue, 1.0, 1.0, 1.0)
            clip: true

            // Saturation overlay (white to transparent gradient)
            Rectangle {
                anchors.fill: parent
                radius: 8
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#FFFFFF" }
                    GradientStop { position: 1.0; color: "#00FFFFFF" }
                }
            }

            // Value overlay (transparent to black gradient)
            Rectangle {
                anchors.fill: parent
                radius: 8
                gradient: Gradient {
                    orientation: Gradient.Vertical
                    GradientStop { position: 0.0; color: "#00000000" }
                    GradientStop { position: 1.0; color: "#000000" }
                }
            }

            // Outer border
            Rectangle {
                anchors.fill: parent
                radius: 8
                color: "transparent"
                border.color: root.mochaSurface0
                border.width: 1
            }

            // Picker Cursor
            Rectangle {
                x: root.saturation * parent.width - width/2
                y: (1.0 - root.value) * parent.height - height/2
                width: 16
                height: 16
                radius: 8
                color: "transparent"
                border.color: "white"
                border.width: 2.5

                // Subtle shadow for readability
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: -1
                    radius: 9
                    color: "transparent"
                    border.color: "black"
                    border.width: 1
                    opacity: 0.4
                }
            }

            MouseArea {
                anchors.fill: parent
                preventStealing: true

                function updateValues(mouse) {
                    var s = Math.max(0.0, Math.min(1.0, mouse.x / svBackground.width));
                    var v = Math.max(0.0, Math.min(1.0, 1.0 - (mouse.y / svBackground.height)));
                    root.saturation = s;
                    root.value = v;
                }

                onPressed: updateValues(mouse)
                onPositionChanged: updateValues(mouse)
            }
        }

        // Hue slider
        Slider {
            id: hueSlider
            width: parent.width
            height: 18
            from: 0.0
            to: 1.0
            value: root.hue
            onMoved: root.hue = value

            background: Rectangle {
                implicitWidth: parent.width
                implicitHeight: 10
                radius: 5
                anchors.verticalCenter: parent.verticalCenter

                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#FF0000" }
                    GradientStop { position: 0.17; color: "#FFFF00" }
                    GradientStop { position: 0.33; color: "#00FF00" }
                    GradientStop { position: 0.5; color: "#00FFFF" }
                    GradientStop { position: 0.67; color: "#0000FF" }
                    GradientStop { position: 0.83; color: "#FF00FF" }
                    GradientStop { position: 1.0; color: "#FF0000" }
                }
                
                border.color: root.mochaSurface0
                border.width: 1
            }

            handle: Rectangle {
                x: hueSlider.leftPadding + hueSlider.visualPosition * (hueSlider.availableWidth - width)
                y: hueSlider.topPadding + hueSlider.availableHeight / 2 - height / 2
                implicitWidth: 16
                implicitHeight: 16
                radius: 8
                color: "white"
                border.color: root.mochaSurface1
                border.width: 1
                
                // Shadow
                Rectangle {
                    anchors.fill: parent
                    anchors.margins: -1
                    radius: 9
                    color: "transparent"
                    border.color: "black"
                    border.width: 1
                    opacity: 0.3
                }
            }
        }
    }
}
