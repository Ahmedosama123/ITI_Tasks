import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Material
import QtQml

ApplicationWindow {
    id: window
    width: 1200
    height: 750
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("My Home")
    color: "DarkBlue"
    Page {
        id: login_page
        anchors.fill: parent
        background: Image {
            anchors.fill: parent
            source: "file:home_background.png"
            visible: true
        }
        Timer {
            interval: 1500
            running: true
            repeat: false
            onTriggered: {
                login_box.visible = true;
            }
        }
        Rectangle {
            id: login_box
            width: parent.width / 3
            height: parent.height / 2
            anchors.horizontalCenter: parent.horizontalCenter
            gradient: Gradient {
                GradientStop {
                    position: 0.25
                    color: "#090D22"
                }
                GradientStop {
                    position: 0.5
                    color: "#11183A"
                }
                GradientStop {
                    position: 0.75
                    color: "#1F164D"
                }
                GradientStop {
                    position: 1
                    color: "#34155B"
                }
            }
            radius: 15
            y: parent.height - height - 50
            visible: false
            ColumnLayout {
                id: login_parent
                anchors.centerIn: parent
                width: parent.width - 50
                height: parent.height - 50
                spacing: 15
                Rectangle {
                    id: user_name_check_box
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height / 4.5
                    color: "#FF5566"
                    radius: 15
                    border.color: "black"
                    border.width: 3
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10
                        Image {
                            id: user_name_icon
                            Layout.preferredWidth: parent.width / 6
                            Layout.fillHeight: true
                            source: "file:account-white-icon.webp"
                        }
                        TextArea {
                            font.pixelSize: 30
                            placeholderText: qsTr("Username")
                            color: "blue"
                        }
                    }
                }
                Rectangle {
                    id: password_check_box
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height / 4.5
                    color: "#FF5566"
                    radius: 15
                    border.color: "black"
                    border.width: 3
                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 10
                        Image {
                            id: password_icon
                            Layout.preferredWidth: parent.width / 6
                            Layout.fillHeight: true
                            source: "file:lock.png"
                        }
                        TextField {
                            font.pixelSize: 30
                            placeholderText: qsTr("password")
                            echoMode: TextInput.Password
                            color: "blue"
                            horizontalAlignment: TextInput.AlignLeft
                            state: "normal"
                            background: Rectangle {
                                anchors.fill: parent
                                color: "#FF5566"
                            }
                        }
                    }
                }
                Rectangle {
                    id: login_button
                    Layout.fillWidth: true
                    Layout.preferredHeight: parent.height / 4.5
                    color: "black"
                    radius: 15
                    Text {
                        anchors.centerIn: parent
                        text: qsTr("Login")
                        font.pixelSize: 30
                        font.bold: true
                        font.italic: true
                        color: "white"
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            login_page.visible = false;
                            swipeView.visible = true;
                        }
                    }
                }
                RowLayout {
                    spacing: 10
                    Layout.alignment: Qt.AlignHCenter
                    Text {
                        text: "Create Account"
                        font.pixelSize: 20
                        color: "yellow"
                    }
                    Text {
                        text: "|"
                        font.pixelSize: 20
                        color: "yellow"
                    }
                    Text {
                        text: "Forget Password?"
                        font.pixelSize: 20
                        color: "yellow"
                    }
                }
            }
        }
    }
    SwipeView {
        id: swipeView
        anchors.fill: parent
        currentIndex: 0
        visible: false
        Page {
            id: home_page
            background: Rectangle {
                anchors.fill: parent
                color: "black"
            }
            header: Rectangle {
                id: homeHeader
                color: "olive"
                width: parent.width
                height: parent.height / 8
                Image {
                    id: home_icon
                    source: "file:home_icon.png"
                    width: 50
                    height: 60
                    x: parent.x + 15
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "Smart Home"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                    x: home_icon.x + home_icon.width + 10
                    color: "white"
                }
                Image {
                    id: bell_icon
                    source: "file:bell.webp"
                    width: 40
                    height: 40
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 150
                }
                Image {
                    id: profile_icon
                    source: "file:profile.png"
                    width: 80
                    height: 80
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 100
                }
                Text {
                    text: "Ahmed Osama"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.centerIn: parent
                    color: "Black"
                }
            }
            RowLayout {
                anchors.fill: parent
                spacing: 10
                Rectangle {
                    id: pages_bar
                    Layout.preferredWidth: parent.width / 6
                    Layout.preferredHeight: parent.height
                    color: "#B89814"
                    radius: 10
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        Rectangle {
                            id: home_bottun
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#FACC0F"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:home_icon.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Home"
                                    font.pixelSize: 30
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 0;
                                }
                            }
                        }
                        Rectangle {
                            id: rooms_bottun
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:room.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Rooms"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 1;
                                }
                            }
                        }
                        Rectangle {
                            id: devices_bottun
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:devices.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Devices"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 2;
                                }
                            }
                        }
                        Rectangle {
                            id: settings_bottun
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:tools.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Settings"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 3;
                                }
                            }
                        }
                    }
                }
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    gradient: Gradient {
                        GradientStop {
                            position: 0.2
                            color: "#0B0F2A"
                        }
                        GradientStop {
                            position: 0.4
                            color: "#121B48"
                        }
                        GradientStop {
                            position: 0.6
                            color: "#22144A"
                        }
                        GradientStop {
                            position: 0.8
                            color: "#3E165B"
                        }
                        GradientStop {
                            position: 1
                            color: "#0D3E6E"
                        }
                    }
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text {
                            text: "Welcome Back,Ahmed"
                            font.pixelSize: 35
                            font.bold: true
                            font.italic: true
                            color: "white"
                        }
                        Text {
                            id: dataTime
                            font.pixelSize: 20
                            font.bold: true
                            font.italic: true
                            color: "white"
                            text: Qt.formatDateTime(new Date(), "dd/MM/yyyy hh:mm:ss  AP")
                            Timer {
                                interval: 1000
                                running: true
                                repeat: true
                                onTriggered: {
                                    dataTime.text = Qt.formatDateTime(new Date(), "dd/MM/yyyy hh:mm:ss  AP");
                                }
                            }
                        }
                        RowLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            Layout.margins: 10
                            ColumnLayout {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.margins: 10
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    radius: 10
                                    gradient: Gradient {
                                        GradientStop {
                                            position: 0.4
                                            color: "#E0F2FE"
                                        }
                                        GradientStop {
                                            position: 0.8
                                            color: "#F0FDFA"
                                        }
                                        GradientStop {
                                            position: 1
                                            color: "#FFFBEB"
                                        }
                                    }
                                    ColumnLayout {
                                        anchors.fill: parent
                                        anchors.margins: 10
                                        spacing: 10
                                        Text {
                                            text: "Living Room"
                                            font.pixelSize: 30
                                            font.bold: true
                                            font.italic: true
                                            color: "black"
                                        }
                                        GridLayout {
                                            Layout.fillWidth: true
                                            Layout.fillHeight: true
                                            columns: 2
                                            Layout.margins: 10
                                            rowSpacing: 10
                                            columnSpacing: 10
                                            Rectangle {
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                radius: 10
                                                Layout.minimumHeight: parent.height / 4
                                                gradient: Gradient {
                                                    GradientStop {
                                                        position: .25
                                                        color: "#070B19"
                                                    }
                                                    GradientStop {
                                                        position: .5
                                                        color: "#0D1E3D"
                                                    }
                                                    GradientStop {
                                                        position: 0.75
                                                        color: "#0F3D59"
                                                    }
                                                    GradientStop {
                                                        position: 1
                                                        color: "#14556F"
                                                    }
                                                }
                                                ColumnLayout {
                                                    anchors.fill: parent
                                                    anchors.margins: 5
                                                    RowLayout {
                                                        Layout.fillWidth: true
                                                        Layout.fillHeight: true
                                                        Image {
                                                            id: mainLightOff
                                                            visible: true
                                                            Layout.preferredHeight: 35
                                                            Layout.preferredWidth: 35
                                                            source: "file:offlight.png"
                                                        }
                                                        Image {
                                                            id: mainLightOn
                                                            visible: false
                                                            Layout.preferredHeight: 35
                                                            Layout.preferredWidth: 35
                                                            source: "file:onlight.png"
                                                        }
                                                        Item {
                                                            Layout.fillWidth: true
                                                        }
                                                        Switch {
                                                            position: 0
                                                            onPositionChanged: {
                                                                mainLightOff.visible = !mainLightOff.visible;
                                                                mainLightOn.visible = !mainLightOn.visible;
                                                            }
                                                        }
                                                    }
                                                    Text {
                                                        text: "MainLight"
                                                        font.pixelSize: 25
                                                        font.bold: true
                                                        color: "White"
                                                    }
                                                }
                                            }
                                            Rectangle {
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                Layout.minimumHeight: parent.height / 4
                                                radius: 10
                                                gradient: Gradient {
                                                    GradientStop {
                                                        position: .25
                                                        color: "#070B19"
                                                    }
                                                    GradientStop {
                                                        position: .5
                                                        color: "#0D1E3D"
                                                    }
                                                    GradientStop {
                                                        position: 0.75
                                                        color: "#0F3D59"
                                                    }
                                                    GradientStop {
                                                        position: 1
                                                        color: "#14556F"
                                                    }
                                                }
                                                ColumnLayout {
                                                    anchors.fill: parent
                                                    anchors.margins: 5
                                                    RowLayout {
                                                        Layout.fillWidth: true
                                                        Layout.fillHeight: true
                                                        Image {
                                                            id: smartTvOff
                                                            visible: true
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:tv.png"
                                                        }
                                                        Image {
                                                            id: smartTVtOn
                                                            visible: false
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:ontv.png"
                                                        }
                                                        Item {
                                                            Layout.fillWidth: true
                                                        }
                                                        Switch {
                                                            position: 0
                                                            onPositionChanged: {
                                                                smartTvOff.visible = !smartTvOff.visible;
                                                                smartTVtOn.visible = !smartTVtOn.visible;
                                                            }
                                                        }
                                                    }
                                                    Text {
                                                        text: "Smart TV"
                                                        font.pixelSize: 25
                                                        font.bold: true
                                                        color: "White"
                                                    }
                                                }
                                            }
                                            Rectangle {
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                Layout.minimumHeight: parent.height / 4
                                                radius: 10
                                                gradient: Gradient {
                                                    GradientStop {
                                                        position: .25
                                                        color: "#070B19"
                                                    }
                                                    GradientStop {
                                                        position: .5
                                                        color: "#0D1E3D"
                                                    }
                                                    GradientStop {
                                                        position: 0.75
                                                        color: "#0F3D59"
                                                    }
                                                    GradientStop {
                                                        position: 1
                                                        color: "#14556F"
                                                    }
                                                }
                                                ColumnLayout {
                                                    anchors.fill: parent
                                                    anchors.margins: 5
                                                    RowLayout {
                                                        Layout.fillWidth: true
                                                        Layout.fillHeight: true
                                                        Image {
                                                            id: fanOff
                                                            visible: true
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:fanoff.png"
                                                        }
                                                        Image {
                                                            id: fanOn
                                                            visible: false
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:fanon.png"
                                                        }
                                                        Item {
                                                            Layout.fillWidth: true
                                                        }
                                                        Switch {
                                                            position: 0
                                                            onPositionChanged: {
                                                                fanOff.visible = !fanOff.visible;
                                                                fanOn.visible = !fanOn.visible;
                                                            }
                                                        }
                                                    }
                                                    Text {
                                                        text: "Fan"
                                                        font.pixelSize: 25
                                                        font.bold: true
                                                        color: "White"
                                                    }
                                                }
                                            }
                                            Rectangle {
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                Layout.minimumHeight: parent.height / 4
                                                radius: 10
                                                gradient: Gradient {
                                                    GradientStop {
                                                        position: .25
                                                        color: "#070B19"
                                                    }
                                                    GradientStop {
                                                        position: .5
                                                        color: "#0D1E3D"
                                                    }
                                                    GradientStop {
                                                        position: 0.75
                                                        color: "#0F3D59"
                                                    }
                                                    GradientStop {
                                                        position: 1
                                                        color: "#14556F"
                                                    }
                                                }
                                                ColumnLayout {
                                                    anchors.fill: parent
                                                    anchors.margins: 5
                                                    RowLayout {
                                                        Layout.fillWidth: true
                                                        Layout.fillHeight: true
                                                        Image {
                                                            id: speakerOff
                                                            visible: true
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:speakeroff.png"
                                                        }
                                                        Image {
                                                            id: speakerOn
                                                            visible: false
                                                            Layout.preferredHeight: 40
                                                            Layout.preferredWidth: 40
                                                            source: "file:speakeron.png"
                                                        }
                                                        Item {
                                                            Layout.fillWidth: true
                                                        }
                                                        Switch {
                                                            position: 0
                                                            onPositionChanged: {
                                                                speakerOff.visible = !speakerOff.visible;
                                                                speakerOn.visible = !speakerOn.visible;
                                                            }
                                                        }
                                                    }
                                                    Text {
                                                        text: "Speaker"
                                                        font.pixelSize: 25
                                                        font.bold: true
                                                        color: "White"
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                RowLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Rectangle {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        radius: 10
                                        gradient: Gradient {
                                            GradientStop {
                                                position: 0.4
                                                color: "#E0F2FE"
                                            }
                                            GradientStop {
                                                position: 0.8
                                                color: "#F0FDFA"
                                            }
                                            GradientStop {
                                                position: 1
                                                color: "#FFFBEB"
                                            }
                                        }
                                        ColumnLayout {
                                            anchors.fill: parent
                                            anchors.margins: 5
                                            Image {
                                                source: "file:security.png"
                                                Layout.preferredWidth: parent.width
                                                Layout.preferredHeight: parent.height / 1.2
                                            }
                                            RowLayout {
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                                Layout.margins: 5
                                                Text {
                                                    id: doorLocked
                                                    text: "Door Locked"
                                                    font.pixelSize: 25
                                                    font.bold: true
                                                    visible: false
                                                }
                                                Text {
                                                    id: doorOpened
                                                    text: "Door Opened"
                                                    font.pixelSize: 25
                                                    font.bold: true
                                                    visible: true
                                                }
                                                Item {
                                                    Layout.fillWidth: true
                                                }
                                                Switch {
                                                    position: 0
                                                    onPositionChanged: {
                                                        doorLocked.visible = !doorLocked.visible;
                                                        doorOpened.visible = !doorOpened.visible;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Rectangle {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true
                                        radius: 10
                                        gradient: Gradient {
                                            GradientStop {
                                                position: 0.4
                                                color: "#E0F2FE"
                                            }
                                            GradientStop {
                                                position: 0.8
                                                color: "#F0FDFA"
                                            }
                                            GradientStop {
                                                position: 1
                                                color: "#FFFBEB"
                                            }
                                        }
                                        ColumnLayout {
                                            anchors.fill: parent
                                            anchors.margins: 10
                                            Text {
                                                text: "Energy"
                                                color: "black"
                                                font.pixelSize: 35
                                                font.bold: true
                                            }
                                            Image {
                                                source: "file:Energy.png"
                                                Layout.fillWidth: true
                                                Layout.fillHeight: true
                                            }
                                        }
                                    }
                                }
                            }
                            ColumnLayout {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                Layout.margins: 10
                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    radius: 10
                                    gradient: Gradient {
                                        GradientStop {
                                            position: 0.4
                                            color: "#E0F2FE"
                                        }
                                        GradientStop {
                                            position: 0.8
                                            color: "#F0FDFA"
                                        }
                                        GradientStop {
                                            position: 1
                                            color: "#FFFBEB"
                                        }
                                    }
                                    Image {
                                        source: "file:climate.png"
                                        anchors.fill: parent
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        Page {
            id: home_page2
            background: Rectangle {
                anchors.fill: parent
                color: "black"
            }
            header: Rectangle {
                id: homeHeader2
                color: "olive"
                width: parent.width
                height: parent.height / 8
                Image {
                    id: home_icon2
                    source: "file:home_icon.png"
                    width: 50
                    height: 60
                    x: parent.x + 15
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "Smart Home"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                    x: home_icon.x + home_icon.width + 10
                    color: "white"
                }
                Image {
                    id: bell_icon2
                    source: "file:bell.webp"
                    width: 40
                    height: 40
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 150
                }
                Image {
                    id: profile_icon2
                    source: "file:profile.png"
                    width: 80
                    height: 80
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 100
                }
                Text {
                    text: "Ahmed Osama"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.centerIn: parent
                    color: "Black"
                }
            }
            RowLayout {
                anchors.fill: parent
                spacing: 10
                Rectangle {
                    id: pages_bar2
                    Layout.preferredWidth: parent.width / 6
                    Layout.preferredHeight: parent.height
                    color: "#B89814"
                    radius: 10
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        Rectangle {
                            id: home_bottun2
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:home_icon.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Home"
                                    font.pixelSize: 30
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 0;
                                }
                            }
                        }
                        Rectangle {
                            id: rooms_bottun2
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#FACC0F"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:room.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Rooms"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 1;
                                }
                            }
                        }
                        Rectangle {
                            id: devices_bottun2
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:devices.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Devices"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 2;
                                }
                            }
                        }
                        Rectangle {
                            id: settings_bottun2
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:tools.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Settings"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 3;
                                }
                            }
                        }
                    }
                }
                Image {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    source: "file:rooms.jpeg"
                }
            }
        }
        Page {
            id: home_page3
            background: Rectangle {
                anchors.fill: parent
                color: "black"
            }
            header: Rectangle {
                id: homeHeader3
                color: "olive"
                width: parent.width
                height: parent.height / 8
                Image {
                    id: home_icon3
                    source: "file:home_icon.png"
                    width: 50
                    height: 60
                    x: parent.x + 15
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "Smart Home"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                    x: home_icon.x + home_icon.width + 10
                    color: "white"
                }
                Image {
                    id: bell_icon3
                    source: "file:bell.webp"
                    width: 40
                    height: 40
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 150
                }
                Image {
                    id: profile_icon3
                    source: "file:profile.png"
                    width: 80
                    height: 80
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 100
                }
                Text {
                    text: "Ahmed Osama"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.centerIn: parent
                    color: "Black"
                }
            }
            RowLayout {
                anchors.fill: parent
                spacing: 10
                Rectangle {
                    id: pages_bar3
                    Layout.preferredWidth: parent.width / 6
                    Layout.preferredHeight: parent.height
                    color: "#B89814"
                    radius: 10
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        Rectangle {
                            id: home_bottun3
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:home_icon.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Home"
                                    font.pixelSize: 30
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 0;
                                }
                            }
                        }
                        Rectangle {
                            id: rooms_bottun3
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:room.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Rooms"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 1;
                                }
                            }
                        }
                        Rectangle {
                            id: devices_bottun3
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#FACC0F"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:devices.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Devices"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 2;
                                }
                            }
                        }
                        Rectangle {
                            id: settings_bottun3
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:tools.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Settings"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 3;
                                }
                            }
                        }
                    }
                }
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.margins: 10
                    gradient: Gradient {
                        GradientStop {
                            position: 0.4
                            color: "#E0F2FE"
                        }
                        GradientStop {
                            position: 0.8
                            color: "#F0FDFA"
                        }
                        GradientStop {
                            position: 1
                            color: "#FFFBEB"
                        }
                    }
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        Text {
                            text: "All Devices"
                            font.pixelSize: 30
                            font.bold: true
                            color: "black"
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            gradient: Gradient {
                                GradientStop {
                                    position: .25
                                    color: "#070B19"
                                }
                                GradientStop {
                                    position: .5
                                    color: "#0D1E3D"
                                }
                                GradientStop {
                                    position: 0.75
                                    color: "#0F3D59"
                                }
                                GradientStop {
                                    position: 1
                                    color: "#14556F"
                                }
                            }
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    Layout.fillHeight: true
                                    Layout.preferredWidth: parent.width / 6
                                    source: "file:onlight.png"
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Layout.margins: 5
                                    Text {
                                        text: "Living Room Light"
                                        font.pixelSize: 40
                                        font.italic: true
                                        color: "white"
                                    }
                                    Text {
                                        id: online
                                        text: "Online"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "lightgreen"
                                        visible: false
                                    }
                                    Text {
                                        id: offline
                                        text: "Offline"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "red"
                                        visible: true
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                }
                                Switch {
                                    position: 0
                                    onPositionChanged: {
                                        online.visible = !online.visible;
                                        offline.visible = !offline.visible;
                                    }
                                }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            gradient: Gradient {
                                GradientStop {
                                    position: .25
                                    color: "#070B19"
                                }
                                GradientStop {
                                    position: .5
                                    color: "#0D1E3D"
                                }
                                GradientStop {
                                    position: 0.75
                                    color: "#0F3D59"
                                }
                                GradientStop {
                                    position: 1
                                    color: "#14556F"
                                }
                            }
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    Layout.fillHeight: true
                                    Layout.preferredWidth: parent.width / 6
                                    source: "file:ontv.png"
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Layout.margins: 5
                                    Text {
                                        text: "Living Room TV"
                                        font.pixelSize: 40
                                        font.italic: true
                                        color: "white"
                                    }
                                    Text {
                                        id: online3
                                        text: "Online"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "lightgreen"
                                        visible: false
                                    }
                                    Text {
                                        id: offline3
                                        text: "Offline"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "red"
                                        visible: true
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                }
                                Switch {
                                    position: 0
                                    onPositionChanged: {
                                        online3.visible = !online3.visible;
                                        offline3.visible = !offline3.visible;
                                    }
                                }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            gradient: Gradient {
                                GradientStop {
                                    position: .25
                                    color: "#070B19"
                                }
                                GradientStop {
                                    position: .5
                                    color: "#0D1E3D"
                                }
                                GradientStop {
                                    position: 0.75
                                    color: "#0F3D59"
                                }
                                GradientStop {
                                    position: 1
                                    color: "#14556F"
                                }
                            }
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    Layout.fillHeight: true
                                    Layout.preferredWidth: parent.width / 6
                                    source: "file:hvac.png"
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Layout.margins: 5
                                    Text {
                                        text: "Bedroom AC"
                                        font.pixelSize: 40
                                        font.italic: true
                                        color: "white"
                                    }
                                    Text {
                                        id: online1
                                        text: "Online"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "lightgreen"
                                        visible: false
                                    }
                                    Text {
                                        id: offline1
                                        text: "Offline"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "red"
                                        visible: true
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                }
                                Switch {
                                    position: 0
                                    onPositionChanged: {
                                        online1.visible = !online1.visible;
                                        offline1.visible = !offline1.visible;
                                    }
                                }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            gradient: Gradient {
                                GradientStop {
                                    position: .25
                                    color: "#070B19"
                                }
                                GradientStop {
                                    position: .5
                                    color: "#0D1E3D"
                                }
                                GradientStop {
                                    position: 0.75
                                    color: "#0F3D59"
                                }
                                GradientStop {
                                    position: 1
                                    color: "#14556F"
                                }
                            }
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    Layout.fillHeight: true
                                    Layout.preferredWidth: parent.width / 6
                                    source: "file:camera.png"
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Layout.margins: 5
                                    Text {
                                        text: "Front Camera"
                                        font.pixelSize: 40
                                        font.italic: true
                                        color: "white"
                                    }
                                    Text {
                                        id: online2
                                        text: "Online"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "lightgreen"
                                        visible: false
                                    }
                                    Text {
                                        id: offline2
                                        text: "Offline"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "red"
                                        visible: true
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                }
                                Switch {
                                    position: 0
                                    onPositionChanged: {
                                        online2.visible = !online2.visible;
                                        offline2.visible = !offline2.visible;
                                    }
                                }
                            }
                        }
                        Rectangle {
                            Layout.fillWidth: true
                            Layout.fillHeight: true
                            radius: 10
                            gradient: Gradient {
                                GradientStop {
                                    position: .25
                                    color: "#070B19"
                                }
                                GradientStop {
                                    position: .5
                                    color: "#0D1E3D"
                                }
                                GradientStop {
                                    position: 0.75
                                    color: "#0F3D59"
                                }
                                GradientStop {
                                    position: 1
                                    color: "#14556F"
                                }
                            }
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    Layout.fillHeight: true
                                    Layout.preferredWidth: parent.width / 6
                                    source: "file:smartplug.png"
                                }
                                ColumnLayout {
                                    Layout.fillWidth: true
                                    Layout.fillHeight: true
                                    Layout.margins: 5
                                    Text {
                                        text: "Smart Plug"
                                        font.pixelSize: 40
                                        font.italic: true
                                        color: "white"
                                    }
                                    Text {
                                        id: online4
                                        text: "Online"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "lightgreen"
                                        visible: false
                                    }
                                    Text {
                                        id: offline4
                                        text: "Offline"
                                        font.pixelSize: 25
                                        font.italic: true
                                        color: "red"
                                        visible: true
                                    }
                                }
                                Item {
                                    Layout.fillWidth: true
                                }
                                Switch {
                                    position: 0
                                    onPositionChanged: {
                                        online4.visible = !online4.visible;
                                        offline4.visible = !offline4.visible;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        Page {
            id: home_page4
            background: Rectangle {
                anchors.fill: parent
                color: "black"
            }
            header: Rectangle {
                id: homeHeader4
                color: "olive"
                width: parent.width
                height: parent.height / 8
                Image {
                    id: home_icon4
                    source: "file:home_icon.png"
                    width: 50
                    height: 60
                    x: parent.x + 15
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    text: "Smart Home"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                    x: home_icon.x + home_icon.width + 10
                    color: "white"
                }
                Image {
                    id: bell_icon4
                    source: "file:bell.webp"
                    width: 40
                    height: 40
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 150
                }
                Image {
                    id: profile_icon4
                    source: "file:profile.png"
                    width: 80
                    height: 80
                    anchors.verticalCenter: parent.verticalCenter
                    x: parent.width - 100
                }
                Text {
                    text: "Ahmed Osama"
                    font.pixelSize: 35
                    font.bold: true
                    font.italic: true
                    anchors.centerIn: parent
                    color: "Black"
                }
            }
            RowLayout {
                anchors.fill: parent
                spacing: 10
                Rectangle {
                    id: pages_bar4
                    Layout.preferredWidth: parent.width / 6
                    Layout.preferredHeight: parent.height
                    color: "#B89814"
                    radius: 10
                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        Rectangle {
                            id: home_bottun4
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:home_icon.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Home"
                                    font.pixelSize: 30
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 0;
                                }
                            }
                        }
                        Rectangle {
                            id: rooms_bottun4
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:room.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Rooms"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 1;
                                }
                            }
                        }
                        Rectangle {
                            id: devices_bottun4
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#B89814"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:devices.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Devices"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 2;
                                }
                            }
                        }
                        Rectangle {
                            id: settings_bottun4
                            Layout.preferredWidth: parent.width
                            Layout.preferredHeight: parent.height / 6
                            color: "#FACC0F"
                            radius: 10
                            RowLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                Image {
                                    source: "file:tools.png"
                                    Layout.preferredWidth: 50
                                    Layout.preferredHeight: 50
                                }
                                Text {
                                    text: "Settings"
                                    font.pixelSize: 22
                                    font.bold: true
                                    font.italic: true
                                    Layout.alignment: Qt.AlignVCenter
                                    color: "Black"
                                }
                            }
                            MouseArea {
                                anchors.fill: parent
                                onClicked: {
                                    swipeView.currentIndex = 3;
                                }
                            }
                        }
                    }
                }
                Image {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    source: "file:settings_page.jpeg"
                }
            }
        }
    }
}
