import QtQuick
import QtQuick.Layouts
/***************************/
Window {
    id: ahmed
    width: 1200
    height: 700
    title: "IVI"
    visible: true
    color: "#181D3B"
    ColumnLayout {
        id: column_bar
        anchors.fill: parent
        spacing: 5
        RowLayout {
            Rectangle {
                id:top_bar
                Layout.preferredWidth: ahmed.width
                Layout.preferredHeight: 70
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop {
                        position: 0.2
                        color: "lightblue"
                    }
                    GradientStop {
                        position: 0.55
                        color: "blue"
                    }
                    GradientStop {
                        position: 1
                        color: "darkblue"
                    }
                }
                radius: 30
                Image {
                    id: bt
                    width: 40
                    height: 40
                    source: "file:bluetooth_PNG72.png"
                    x: 10
                    anchors.verticalCenter: parent.verticalCenter
                    visible:true
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            bt.visible=false
                            bt_on.visible=true
                            console.log("Bluetooth ON")
                        }
                    }
                }
                Image {
                    id: bt_on
                    width: 40
                    height: 40
                    source: "file:bria-rmbg3-cutout.png"
                    x: 10
                    anchors.verticalCenter: parent.verticalCenter
                    visible:false
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            bt.visible=true
                            bt_on.visible=false
                            console.log("Bluetooth OFF")
                        }
                    }
                }
                Image {
                    id: wifi
                    width: 40
                    height: 40
                    source: "file:wifi.png"
                    x: 10 + bt.width
                    anchors.verticalCenter: parent.verticalCenter
                    visible:true
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            wifi_on.visible=true
                            wifi.visible=false
                            console.log("Wifi ON")
                        }
                    }
                }
                Image {
                    id: wifi_on
                    width: 40
                    height: 40
                    source: "file:wifi(1).png"
                    x: 10 + bt.width
                    anchors.verticalCenter: parent.verticalCenter
                    visible:false
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            wifi_on.visible=false
                            wifi.visible=true
                            console.log("Wifi OFF")
                        }
                    }
                }
                Image {
                    id: volume
                    width: 40
                    height: 40
                    source: "file:volume-high.png"
                    x: 20 + wifi.width + bt.width
                    anchors.verticalCenter: parent.verticalCenter
                    visible:true
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            volume_off.visible=true
                            volume.visible=false
                            console.log("Volume Mute")
                        }
                    }
                }
                Image {
                    id: volume_off
                    width: 40
                    height: 40
                    source: "file:463893-200.png"
                    x: 20 + wifi.width + bt.width
                    anchors.verticalCenter: parent.verticalCenter
                    visible:false
                    MouseArea{
                        anchors.fill:parent
                        onClicked:{
                            volume_off.visible=false
                            volume.visible=true
                            console.log("Volume Restore")
                        }
                    }
                }
                Text {
                    id: volume_level
                    text: "72"
                    font.pixelSize: 20
                    x: 25 + wifi.width + bt.width + volume.width
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    id: clock
                    anchors.centerIn: parent
                    font.pixelSize: 30
                    color: "white"
                    font.bold: true
                    font.italic: true
                    text: Qt.formatTime(new Date(), "hh:mm:ss AP")
                    Timer{
                        interval: 1000
                        running: true
                        repeat: true
                        onTriggered: clock.text = Qt.formatTime(new Date(), "hh:mm:ss AP")
                    }
                }
                Image {
                    id: user
                    width: 40
                    height: 40
                    source: "file:accountt.png"
                    x: ahmed.width - 200
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    id: user_name
                    x: user.x + user.width + 10
                    font.pixelSize: 15
                    color: "white"
                    font.bold: true
                    font.italic: true
                    anchors.verticalCenter: parent.verticalCenter
                    text: "user_name"
                }
                Image {
                    id: change_user
                    width: 20
                    height: 20
                    source: "file:png-transparent-arrow-computer-icons-logo-white-down-arrow-miscellaneous-angle-rectangle-thumbnail(1).png"
                    x: user_name.x + user_name.width + 10
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
        RowLayout {
                Layout.leftMargin:3
                Layout.rightMargin:3
            Rectangle {
                id:maps_box
                Layout.leftMargin:3
                Layout.rightMargin:3
                Layout.preferredHeight:ahmed.height-160
                Layout.preferredWidth:ahmed.width/2.5
                color:"black"
                radius:10
                ColumnLayout{
                Rectangle{
                  id:maps_top
                  Layout.preferredWidth:maps_box.width
                  Layout.preferredHeight:60
                  color:"darkblue"
                  radius:10
                  Image {
                      id: map_icon
                      source: "file:3082383.png"
                      x:20
                      anchors.verticalCenter:parent.verticalCenter
                      width:40
                      height:40
                  }
                  Text{
                      anchors.verticalCenter:parent.verticalCenter
                      x:60
                      text:"Map"
                      color:"white"
                      font.bold:true
                      font.italic:true
                      font.pixelSize:25
                  }
                  Image{
                      id: map_right_arrow
                      source: "file:right(1).png"
                      x:parent.width-40
                      anchors.verticalCenter:parent.verticalCenter
                      width:20
                      height:20
                  }
                }
                Image {
                    id: maps
                    Layout.preferredWidth: maps_box.width
                    Layout.preferredHeight: maps_box.height-65
                    source:"file:maps.jpeg"
                    Rectangle{
                        id:threeD
                        y:parent.y+150
                        width:50
                        height:50
                        radius:50
                        color:"#448C1D"
                        border{
                            width:5
                            color:"#1D3B0B"
                        }
                        Text{
                            text:"3D"
                            anchors.centerIn:parent
                            color:"black"
                            font.pixelSize:20
                            font.bold:true
                        }
                    }
                    Rectangle{
                        y:threeD.y+threeD.height+10
                        width:50
                        height:50
                        radius:50
                        color:"#448C1D"
                        border{
                            width:5
                            color:"#1D3B0B"
                        }
                        Text{
                            text:"+"
                            anchors.centerIn:parent
                            color:"black"
                            font.pixelSize:33
                            font.bold:true
                        }
                    }
                    Rectangle{
                        y:threeD.y+threeD.height+threeD.height+20
                        width:50
                        height:50
                        radius:50
                        color:"#448C1D"
                        border{
                            width:5
                            color:"#1D3B0B"
                        }
                        Text{
                            text:"-"
                            anchors.centerIn:parent
                            color:"black"
                            font.pixelSize:43
                            font.bold:true
                        }
                    }
                }
                }
            }
            Rectangle {
                id:radio_box
                Layout.leftMargin:3
                Layout.rightMargin:3
                Layout.preferredHeight:ahmed.height-160
                Layout.preferredWidth:ahmed.width/3.5
                color:"black"
                radius:10
                ColumnLayout{
                Rectangle{
                  id:radio_top
                  Layout.preferredWidth:radio_box.width
                  Layout.preferredHeight:60
                  color:"darkblue"
                  radius:10
                  Image {
                      id: radio_icon
                      source: "file:radio.png"
                      x:20
                      anchors.verticalCenter:parent.verticalCenter
                      width:30
                      height:40
                  }
                  Text{
                      anchors.verticalCenter:parent.verticalCenter
                      x:60
                      text:"Radio"
                      color:"white"
                      font.bold:true
                      font.italic:true
                      font.pixelSize:25
                  }
                  Image{
                      id: radio_right_arrow
                      source: "file:right(1).png"
                      x:parent.width-40
                      anchors.verticalCenter:parent.verticalCenter
                      width:20
                      height:20
                  }
                }
                Image {
                    id: radio
                    Layout.preferredWidth: radio_box.width
                    Layout.preferredHeight: radio_box.height-65
                    source:"file:radio_image.jpeg"
                }
                }
            }
            Rectangle {
                id:hvac_box
                Layout.leftMargin:3
                Layout.rightMargin:3
                Layout.preferredHeight:ahmed.height-160
                Layout.preferredWidth:ahmed.width/3.5
                color:"black"
                radius:10
                ColumnLayout{
                Rectangle{
                  id:hvac_top
                  Layout.preferredWidth:hvac_box.width
                  Layout.preferredHeight:60
                  color:"darkblue"
                  radius:10
                  Image {
                      id:hvac_icon
                      source: "file:snow.png"
                      x:20
                      anchors.verticalCenter:parent.verticalCenter
                      width:40
                      height:40
                  }
                  Text{
                      anchors.verticalCenter:parent.verticalCenter
                      x:60
                      text:"HVAC"
                      color:"white"
                      font.bold:true
                      font.italic:true
                      font.pixelSize:25
                  }
                  Image{
                      id: hvac_right_arrow
                      source: "file:right(1).png"
                      x:parent.width-40
                      anchors.verticalCenter:parent.verticalCenter
                      width:20
                      height:20
                  }
                }
                Image {
                    id:hvac
                    Layout.preferredWidth: hvac_box.width
                    Layout.preferredHeight:hvac_box.height-65
                    source:"file:HVAC_box.jpeg"Librar
                }
                }
            }
        }
        RowLayout {
            Rectangle {
                id: bottom_bar
                Layout.preferredWidth:ahmed.width
                Layout.preferredHeight:70
                color:"darkblue"
                radius:30
                RowLayout{
                    Rectangle{
                       id:home
                       Layout.preferredWidth: ahmed.width/5
                       Layout.preferredHeight: 70
                       color:"darkcyan"
                       radius: 30
                          ColumnLayout{
                              anchors.centerIn:parent
                          Image {
                             Layout.topMargin:5
                              id: home_img
                              Layout.preferredWidth: 60
                              Layout.preferredHeight: 40
                              source: "file:Minimalist White Home Icon.png"
                               Layout.alignment:Qt.AlignHCenter
                          }
                          Text {
                              Layout.bottomMargin:5
                              id: home_text
                              font.pixelSize: 15
                              color: "white"
                              font.bold: true
                              font.italic: true
                              text: "Home"
                              Layout.alignment:Qt.AlignHCenter
                          }
                          }
                          MouseArea{
                              anchors.fill:parent
                              onClicked:{
                                home.color="darkcyan"
                                navigation.color="darkblue"
                                media.color="darkblue"
                                phone.color="darkblue"
                                settings.color="darkblue"
                                console.log("Home Page")
                              }
                          }
                    }
                    Rectangle{
                       id:navigation
                       Layout.preferredWidth: ahmed.width/5
                       Layout.preferredHeight: 70
                       color:"darkblue"
                       radius:30
                       ColumnLayout{
                           anchors.centerIn:parent
                       Image {
                          Layout.topMargin:5
                           id: navigation_img
                           Layout.preferredWidth: 40
                           Layout.preferredHeight: 40
                           source: "file:White Compass Arrow on Black.png"
                            Layout.alignment:Qt.AlignHCenter
                       }
                       Text {
                           Layout.bottomMargin:5
                           id: navigation_text
                           font.pixelSize: 15
                           color: "white"
                           font.bold: true
                           font.italic: true
                           text: "Navigation"
                           Layout.alignment:Qt.AlignHCenter
                       }
                       }
                       MouseArea{
                           anchors.fill:parent
                           onClicked:{
                             home.color="darkblue"
                             navigation.color="darkcyan"
                             media.color="darkblue"
                             phone.color="darkblue"
                             settings.color="darkblue"
                               console.log("Navigation Page")
                           }
                       }
                    }
                    Rectangle{
                       id:media
                       Layout.preferredWidth: ahmed.width/5
                       Layout.preferredHeight: 70
                       color:"darkblue"
                       radius:30
                       ColumnLayout{
                           anchors.centerIn:parent
                       Image {
                          Layout.topMargin:5
                           id: media_img
                           Layout.preferredWidth: 40
                           Layout.preferredHeight: 40
                           source: "file:Minimalist White Play Button.png"
                            Layout.alignment:Qt.AlignHCenter
                       }
                       Text {
                           Layout.bottomMargin:5
                           id: media_text
                           font.pixelSize: 15
                           color: "white"
                           font.bold: true
                           font.italic: true
                           text: "Media"
                           Layout.alignment:Qt.AlignHCenter
                       }
                       }
                       MouseArea{
                           anchors.fill:parent
                           onClicked:{
                             home.color="darkblue"
                             navigation.color="darkblue"
                             media.color="darkcyan"
                             phone.color="darkblue"
                             settings.color="darkblue"
                            console.log("Media Page")
                           }
                       }
                    }
                    Rectangle{
                       id:phone
                       Layout.preferredWidth: ahmed.width/5-22
                       Layout.preferredHeight: 70
                       color:"darkblue"
                       radius:30
                       ColumnLayout{
                           anchors.centerIn:parent
                       Image {
                          Layout.topMargin:5
                           id: phone_img
                           Layout.preferredWidth: 30
                           Layout.preferredHeight: 30
                           source: "file:images(1).png"
                            Layout.alignment:Qt.AlignHCenter
                       }
                       Text {
                           Layout.bottomMargin:5
                           id: phone_text
                           font.pixelSize: 15
                           color: "white"
                           font.bold: true
                           font.italic: true
                           text: "phone"
                           Layout.alignment:Qt.AlignHCenter
                       }
                       }
                       MouseArea{
                           anchors.fill:parent
                           onClicked:{
                             home.color="darkblue"
                             navigation.color="darkblue"
                             media.color="darkblue"
                             phone.color="darkcyan"
                             settings.color="darkblue"
                               console.log("Phone Page")
                           }
                       }
                    }
                    Rectangle{
                       id:settings
                       Layout.preferredWidth: ahmed.width/5
                       Layout.preferredHeight: 70
                       color:"darkblue"
                       radius:30
                       ColumnLayout{
                           anchors.centerIn:parent
                       Image {
                          Layout.topMargin:5
                           id: settings_img
                           Layout.preferredWidth: 30
                           Layout.preferredHeight: 30
                           source: "file:settings(1).png"
                            Layout.alignment:Qt.AlignHCenter
                       }
                       Text {
                           Layout.bottomMargin:5
                           id: settings_text
                           font.pixelSize: 15
                           color: "white"
                           font.bold: true
                           font.italic: true
                           text: "Settings"
                           Layout.alignment:Qt.AlignHCenter
                       }
                       }
                       MouseArea{
                           anchors.fill:parent
                           onClicked:{
                             home.color="darkblue"
                             navigation.color="darkblue"
                             media.color="darkblue"
                             phone.color="darkblue"
                             settings.color="darkcyan"
                            console.log("Settinge Page")
                           }
                       }
                    }
                }
            }
        }
    }
}
