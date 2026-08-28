import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import QtQuick.Dialogs
import Core 1.0

ApplicationWindow {
    id: window

    width: 1180
    height: 760
    minimumWidth: 760
    minimumHeight: 560
    visible: true
    title: qsTr("Logscope")
    color: palette.canvas

    // Connect this property to the registered LogsFilter object in the application shell.
    // Example: logsFilter: LogsFilter { id: filter }
    property var logsFilter: null
    property string selectedType: "ERROR"
    property bool hasFile: logsFilter !== null && logsFilter.filePath !== ""

    QtObject {
        id: palette
        readonly property color canvas: "#111315"
        readonly property color surface: "#181b1e"
        readonly property color surfaceRaised: "#202428"
        readonly property color line: "#30353a"
        readonly property color text: "#f0f1ed"
        readonly property color muted: "#8d969d"
        readonly property color accent: "#e6b566"
        readonly property color accentSoft: "#3d3325"
        readonly property color green: "#8bc7a0"
    }

    FileDialog {
        id: fileDialog
        title: qsTr("Choose a log file")
        nameFilters: [qsTr("Log files (*.log *.txt)"), qsTr("All files (*)")]
        onAccepted: {
            if (window.logsFilter)
                window.logsFilter.filePath = selectedFile.toString()

            let filePath = fileDialog.selectedFile.toString();
            LogsFilter.filePath = filePath
        }
    }

    Shortcut {
        sequence: "Ctrl+O"
        onActivated: fileDialog.open()
    }

    Rectangle {
        anchors.fill: parent
        color: palette.canvas

        // Quiet architectural lines give the dark canvas depth without decorative noise.
        Rectangle {
            x: 0
            y: 0
            width: parent.width
            height: 1
            color: palette.line
        }
        ColumnLayout {
            anchors.fill: parent
            spacing: 0

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 76
                color: palette.surface

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 34
                    anchors.rightMargin: 34
                    spacing: 18

                    Rectangle {
                        Layout.preferredWidth: 32
                        Layout.preferredHeight: 32
                        radius: 9
                        color: palette.accent

                        Text {
                            anchors.centerIn: parent
                            text: "L"
                            color: palette.canvas
                            font.pixelSize: 18
                            font.bold: true
                        }
                    }

                    Column {
                        spacing: 2
                        Layout.alignment: Qt.AlignVCenter

                        Text {
                            text: qsTr("LOGSCOPE")
                            color: palette.text
                            font.pixelSize: 15
                            font.letterSpacing: 2.1
                            font.bold: true
                        }
                        Text {
                            text: qsTr("LOCAL LOG ANALYSIS")
                            color: palette.muted
                            font.pixelSize: 9
                            font.letterSpacing: 1.5
                        }
                    }

                    Item { Layout.fillWidth: true }

                    Text {
                        text: qsTr("OFFLINE WORKSPACE")
                        color: palette.muted
                        font.pixelSize: 10
                        font.letterSpacing: 1.3
                    }
                    Rectangle {
                        Layout.preferredWidth: 8
                        Layout.preferredHeight: 8
                        radius: 4
                        color: palette.green
                    }
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 0

                Rectangle {
                    Layout.fillHeight: true
                    Layout.preferredWidth: 260
                    color: palette.canvas

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 26
                        spacing: 24

                        Text {
                            text: qsTr("WORKSPACE")
                            color: palette.muted
                            font.pixelSize: 10
                            font.letterSpacing: 1.8
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 128
                            radius: 10
                            color: palette.surface
                            border.color: fileDropArea.containsDrag ? palette.accent : palette.line

                            DropArea {
                                id: fileDropArea
                                anchors.fill: parent
                                onDropped: function(drop) {
                                    if (drop.hasUrls && drop.urls.length && window.logsFilter)
                                        window.logsFilter.filePath = drop.urls[0].toString()
                                }
                            }

                            Column {
                                anchors.centerIn: parent
                                spacing: 10

                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: "+"
                                    color: palette.accent
                                    font.pixelSize: 26
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("DROP LOG FILE")
                                    color: palette.text
                                    font.pixelSize: 11
                                    font.letterSpacing: 1.2
                                    font.bold: true
                                }
                                Text {
                                    anchors.horizontalCenter: parent.horizontalCenter
                                    text: qsTr("or browse from disk")
                                    color: palette.muted
                                    font.pixelSize: 11
                                }
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor
                                onClicked: fileDialog.open()
                            }
                        }

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 9

                            Text {
                                text: qsTr("CURRENT FILE")
                                color: palette.muted
                                font.pixelSize: 10
                                font.letterSpacing: 1.6
                            }
                            Text {
                                Layout.fillWidth: true
                                text: LogsFilter.filePath ? LogsFilter.filePath : qsTr("No file selected")
                                color: window.hasFile ? palette.text : palette.muted
                                font.pixelSize: 13
                                elide: Text.ElideMiddle
                            }
                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 1
                                color: palette.line
                            }
                        }

                        Item { Layout.fillHeight: true }

                        Text {
                            text: qsTr("CTRL + O   OPEN FILE")
                            color: palette.muted
                            font.pixelSize: 10
                            font.letterSpacing: 1.1
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: palette.surface

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 38
                        spacing: 28

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            Text {
                                text: qsTr("FILTER YOUR SIGNAL")
                                color: palette.accent
                                font.pixelSize: 10
                                font.letterSpacing: 2
                                font.bold: true
                            }
                            Text {
                                text: qsTr("Find the lines that matter.")
                                color: palette.text
                                font.pixelSize: 30
                                font.weight: Font.Medium
                            }
                            Text {
                                text: qsTr("Choose a log level to isolate relevant events from your file.")
                                color: palette.muted
                                font.pixelSize: 13
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 12

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 8
                                Text {
                                    text: qsTr("LOG LEVEL")
                                    color: palette.muted
                                    font.pixelSize: 10
                                    font.letterSpacing: 1.4
                                }
                                ComboBox {
                                    id: typePicker
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 46
                                    model: ["INFO", "ERROR", "WARNING"]
                                    currentIndex: model.indexOf(window.selectedType)
                                    onActivated: window.selectedType = currentText

                                    contentItem: Text {
                                        leftPadding: 16
                                        text: typePicker.currentText
                                        color: palette.text
                                        font.pixelSize: 13
                                        verticalAlignment: Text.AlignVCenter
                                    }
                                    background: Rectangle {
                                        radius: 8
                                        color: palette.surfaceRaised
                                        border.color: typePicker.activeFocus ? palette.accent : palette.line
                                    }
                                    indicator: Text {
                                        x: typePicker.width - width - 15
                                        y: (typePicker.height - height) / 2
                                        text: "▾"
                                        color: palette.muted
                                        font.pixelSize: 16
                                    }
                                }
                            }

                            Button {
                                id: filterButton
                                Layout.preferredWidth: 138
                                Layout.preferredHeight: 46
                                Layout.alignment: Qt.AlignBottom
                                text: qsTr("FILTER LOGS")
                                enabled: LogsFilter.filePath

                                contentItem: Text {
                                    text: filterButton.text
                                    color: filterButton.enabled ? palette.canvas : palette.muted
                                    font.pixelSize: 11
                                    font.bold: true
                                    font.letterSpacing: 0.8
                                    horizontalAlignment: Text.AlignHCenter
                                    verticalAlignment: Text.AlignVCenter
                                }
                                background: Rectangle {
                                    radius: 8
                                    color: filterButton.enabled ? palette.accent : palette.surfaceRaised
                                    border.color: filterButton.enabled ? palette.accent : palette.line
                                }
                                onClicked: {
                                    if (window.logsFilter)
                                        window.logsFilter.searchLogs(window.selectedType)

                                    LogsFilter.searchLogs(typePicker.currentText)
                                }
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 10

                            Rectangle {
                                Layout.preferredWidth: 8
                                Layout.preferredHeight: 8
                                radius: 4
                                color: window.hasFile ? palette.green : palette.muted
                            }
                            Text {
                                text: window.hasFile ? qsTr("READY TO FILTER") : qsTr("SELECT A FILE TO BEGIN")
                                color: window.hasFile ? palette.green : palette.muted
                                font.pixelSize: 10
                                font.letterSpacing: 1.2
                            }
                            Item { Layout.fillWidth: true }
                            Text {
                                text: window.hasFile ? qsTr("SOURCE: LOCAL") : ""
                                color: palette.muted
                                font.pixelSize: 10
                                font.letterSpacing: 1.1
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            color: palette.canvas
                            border.color: palette.line

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 18
                                spacing: 14

                                RowLayout {
                                    Layout.fillWidth: true
                                    Text {
                                        text: qsTr("FILTERED OUTPUT")
                                        color: palette.text
                                        font.pixelSize: 11
                                        font.bold: true
                                        font.letterSpacing: 1.3
                                    }
                                    Rectangle {
                                        Layout.preferredWidth: 1
                                        Layout.preferredHeight: 14
                                        color: palette.line
                                    }
                                    Text {
                                        text: window.selectedType
                                        color: palette.accent
                                        font.pixelSize: 10
                                        font.bold: true
                                        font.letterSpacing: 1
                                    }
                                    Item { Layout.fillWidth: true }
                                    Text {
                                        text: qsTr("READ ONLY")
                                        color: palette.muted
                                        font.pixelSize: 9
                                        font.letterSpacing: 1.2
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 1
                                    color: palette.line
                                }

                                ScrollView {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    clip: true

                                    TextArea {
                                        id: outputArea
                                        readOnly: true
                                        text: LogsFilter.filteredLogs ? LogsFilter.filteredLogs : ""
                                        placeholderText: qsTr("Filtered log lines will appear here...")
                                        placeholderTextColor: "#596168"
                                        color: "#c6d1cb"
                                        selectionColor: palette.accentSoft
                                        selectedTextColor: palette.text
                                        font.family: "Consolas"
                                        font.pixelSize: 12
                                        wrapMode: TextArea.Wrap
                                        background: null
                                        padding: 0
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
