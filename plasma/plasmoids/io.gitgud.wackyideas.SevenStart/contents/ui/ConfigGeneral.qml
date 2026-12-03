/***************************************************************************
 *   Copyright (C) 2014 by Eike Hein <hein@kde.org>                        *
 *                                                                         *
 *   This program is free software; you can redistribute it and/or modify  *
 *   it under the terms of the GNU General Public License as published by  *
 *   the Free Software Foundation; either version 2 of the License, or     *
 *   (at your option) any later version.                                   *
 *                                                                         *
 *   This program is distributed in the hope that it will be useful,       *
 *   but WITHOUT ANY WARRANTY; without even the implied warranty of        *
 *   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the         *
 *   GNU General Public License for more details.                          *
 *                                                                         *
 *   You should have received a copy of the GNU General Public License     *
 *   along with this program; if not, write to the                         *
 *   Free Software Foundation, Inc.,                                       *
 *   51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA .        *
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Layouts

import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.components as PlasmaComponents
import org.kde.kcmutils as KCM
import org.kde.draganddrop as DragDrop
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasmoid

import org.kde.iconthemes as KIconThemes
import org.kde.plasma.private.kicker as Kicker

KCM.SimpleKCM {
    id: configGeneral

    width: childrenRect.width
    height: childrenRect.height

    property string cfg_icon: Plasmoid.configuration.icon

    property bool cfg_useCustomButtonImage: Plasmoid.configuration.useCustomButtonImage

    property string cfg_customButtonImage: Plasmoid.configuration.customButtonImage
    property string cfg_customButtonImageHover: Plasmoid.configuration.customButtonImageHover
    property string cfg_customButtonImageActive: Plasmoid.configuration.customButtonImageActive
    
    property alias cfg_showRecentsView: showRecentsView.checked
    property alias cfg_offsetFloatingOrb: offsetFloatingOrb.checked
    property alias cfg_accurateSearchBar: accurateSearchBar.checked

    property alias cfg_appNameFormat: appNameFormat.currentIndex
    property alias cfg_switchCategoriesOnHover: switchCategoriesOnHover.checked
    property alias cfg_stickOutOrb: stickOutOrb.checked
    property alias cfg_enableShadow: enableShadow.checked
    property alias cfg_useFullName: useFullName.checked
    property alias cfg_useGenericIcons: useGenericIcons.checked

    property alias cfg_useExtraRunners: useExtraRunners.checked

    property alias cfg_numberRows: numberRows.value
    property alias cfg_orbWidth: orbWidth.value

    property alias cfg_defaultRunnerApp: defaultRunnerApp.currentValue

    component CustomGroupBox: GroupBox {
        id: gbox
        label: Label {
            id: lbl
            x: gbox.leftPadding + 2
            y: lbl.implicitHeight/2-gbox.bottomPadding-1
            width: lbl.implicitWidth
            text: gbox.title
            elide: Text.ElideRight
            Rectangle {
                anchors.fill: parent
                anchors.leftMargin: -2
                anchors.rightMargin: -2
                color: Kirigami.Theme.backgroundColor
                z: -1
            }
        }
        background: Rectangle {
            y: gbox.topPadding - gbox.bottomPadding*2
            width: parent.width
            height: parent.height - gbox.topPadding + gbox.bottomPadding*2
            color: "transparent"
            border.color: "#d5dfe5"
            radius: 3
        }
    }

    ColumnLayout {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Kirigami.Units.gridUnit*4
        anchors.rightMargin: Kirigami.Units.gridUnit*4

        CustomGroupBox {
            id: orbGroup


            title: i18n("开始按钮纹理")

            Layout.fillWidth: true

            ColumnLayout {
                anchors.fill: parent
                IconPicker {
                    id: iconPickerNormal
                    currentIcon: cfg_customButtonImage
                    defaultIcon: ""
                    onIconChanged: iconName => { cfg_customButtonImage = iconName; }
                    Layout.fillWidth: true
                }
                RowLayout {

                    Text {
                        text: i18n("开始按钮大小 (0 为默认/无缩放):")
                    }
                    SpinBox{
                        id: orbWidth
                        from: 0
                        to: 500
                    }
                }

            }


        }
        CustomGroupBox {
            Layout.fillWidth: true

            title: i18n("行为")

            //flat: false

            ColumnLayout {

                RowLayout {
                    visible: false
                    Label {
                        text: i18n("显示软件格式为：")
                    }

                    ComboBox {
                        id: appNameFormat

                        Layout.fillWidth: true

                        model: [i18n("仅名字"), i18n("仅描述"), i18n("名字 (描述)"), i18n("描述 (名字)")]
                    }
                }

                CheckBox {
                    id: switchCategoriesOnHover

                    visible: false
                    text: i18n("悬浮时切换分类")
                }
                CheckBox {
                    id: useExtraRunners
                    visible: false
                    text: i18n("展开搜索到书签、文件和邮件")
                }
                CheckBox {
                    id: stickOutOrb

                    text: i18n("为更短的任务栏启用浮动开始按钮")
                }
                CheckBox {
                    id: showRecentsView
                    text: i18n("显示最近程序")
                    visible: false
                }
                CheckBox {
                    id: useFullName
                    text: i18n("显示完整名字");
                }
                CheckBox {
                    id: useGenericIcons
                    text: i18n("分类使用通用的文件夹图标");
                }
                RowLayout{
                    Layout.fillWidth: true

                    Label {
                        Layout.leftMargin: Kirigami.Units.smallSpacing
                        text: i18n("近期程序的显示数量:")
                    }
                    SpinBox{
                        id: numberRows
                        from: 0
                        to: 15
                    }
                }
            }
        }

        CustomGroupBox {
            Layout.fillWidth: true
            title: i18n("设定")

            ColumnLayout {
                CheckBox {
                    id: accurateSearchBar
                    text: i18n("在搜索文本框上应用不均匀填充")
                }
                CheckBox {
                    id: offsetFloatingOrb
                    text: i18n("浮动开始按钮偏移到任务栏")
                }
                CheckBox {
                    id: enableShadow
                    text: i18n("启用阴影效果")
                }
                RowLayout {
                    Text {
                        text: i18n("选择“运行”所打开的运行器")
                    }
                    ComboBox {
                        id: defaultRunnerApp
                        model: [
                            { value: "krunner --replace", text: i18n("KRunner")},
                            { value: "execbin", text: i18n("Execbin")},
                        ]
                        textRole: "text"
                        valueRole: "value"
                    }
                }
            }
        }

    }


    Component.onCompleted: {
		if(Plasmoid.configuration.stickOutOrb) Plasmoid.setTransparentWindow();
    }
	Component.onDestruction: {
		if(Plasmoid.configuration.stickOutOrb) Plasmoid.setTransparentWindow();
    }
}
