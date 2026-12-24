/*
    SPDX-FileCopyrightText: 2026 Joseph Crowell <joseph.w.crowell@gmail.com>

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Window {
    width: 100
    height: 100
    visible: true
    readonly property bool active: Kirigami.Theme.toolsArea.active
    readonly property color backgroundColor: Kirigami.Theme.toolsArea.backgroundColor
    readonly property color inactiveBackgroundColor: Kirigami.Theme.toolsArea.inactiveBackgroundColor
    readonly property color separatorColor: Kirigami.Theme.toolsArea.separatorColor
    readonly property bool blurBehind: Kirigami.Theme.toolsArea.blurBehind
    readonly property bool titleBarHidden: Kirigami.Theme.toolsArea.titleBarHidden
    readonly property bool translucent: Kirigami.Theme.toolsArea.translucent

    // A window of this style: Kirigami leaves its colour and background to the style.
    readonly property QQC2.ApplicationWindow styledWindow: QQC2.ApplicationWindow {
        width: 50
        height: 50
        visible: false
    }

    // A Kirigami window of this style: it layers the style's background for the tools area.
    readonly property Kirigami.AbstractApplicationWindow kirigamiWindow: Kirigami.AbstractApplicationWindow {
        width: 50
        height: 50
        visible: false
    }
}
