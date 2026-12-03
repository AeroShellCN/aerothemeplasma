
import QtQuick
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Window
import QtCore
import org.kde.plasma.plasmoid
import org.kde.plasma.private.kicker as Kicker
import org.kde.coreaddons as KCoreAddons // kuser
import org.kde.kitemmodels as KItemModels


Item {
    id: models
    KCoreAddons.KUser {   id: kuser  }  // Used for getting the username and icon.
    Kicker.RecentUsageModel {
        id: fileUsageModel
        ordering: 0
        shownItems: Kicker.RecentUsageModel.OnlyDocs
    }

    property var firstCategory:
    [
        {
            name: i18n("Home 目录"),
            itemText: Plasmoid.configuration.useFullName ? kuser.fullName : kuser.loginName,
            description: i18n("打开个人文件夹。"),
            itemIcon: "user-home",
            itemIconFallback: "unknown",
            executableString: StandardPaths.writableLocation(StandardPaths.HomeLocation),
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("文档"),
            itemText: i18n("文档"),
            description: i18n("访问信件，报告，便笺以及其他类型的文档。"),
            itemIcon: "library-txt",
            itemIconFallback: "folder-library",
            executableString: StandardPaths.writableLocation(StandardPaths.DocumentsLocation),
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("图片"),
            itemText: i18n("图片"),
            description: i18n("查看和组织数字图片。"),
            itemIcon: "library-images",
            itemIconFallback: "folder-image",
            executableString: StandardPaths.writableLocation(StandardPaths.PicturesLocation),
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("音乐"),
            itemText: i18n("音乐"),
            description: i18n("播放音乐和其他音频文件。"),
            itemIcon: "library-music",
            itemIconFallback: "folder-music",
            executableString: StandardPaths.writableLocation(StandardPaths.MusicLocation),
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("视频"),
            itemText: i18n("视频"),
            description: i18n("观看家庭电影和其他数字视频。"),
            itemIcon: "library-video",
            itemIconFallback: "folder-videos",
            executableString: StandardPaths.writableLocation(StandardPaths.MoviesLocation),
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("下载"),
            itemText: i18n("下载"),
            description: i18n("查找 Internet 下载以及最喜欢的网页链接。"),
            itemIcon: "folder-download",
            itemIconFallback: "folder-download",
            executableString: StandardPaths.writableLocation(StandardPaths.DownloadLocation),
            menuModel: null,
            executeProgram: false
        },

    ]
    property var secondCategory:
    [
        {
            name: i18n("游戏"),
            itemText: i18n("游戏"),
            description: i18n("在计算机上运行和管理游戏。"),
            itemIcon: "applications-games",
            itemIconFallback: "folder-games",
            executableString: "applications:///Games/",
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("最近文件"),
            itemText: i18n("最近文件"),
            description: "",
            itemIcon: "document-open-recent",
            itemIconFallback: "folder-documents",
            executableString: "recentlyused:/",
            menuModel: fileUsageModel,
            executeProgram: false
        },
        {
            name: i18n("计算机"),
            itemText: i18n("计算机"),
            description: i18n("查看连接到计算机的磁盘驱动器和其他硬件。"),
            itemIcon: "computer",
            itemIconFallback: "unknown",
            executableString: "file:///.",
            menuModel: null,
            executeProgram: false
        },
        {
            name: i18n("网络"),
            itemText: i18n("网络"),
            description: i18n("访问网络中的计算机和设备。"),
            itemIcon: "folder-network",
            itemIconFallback: "network-server",
            executableString: "remote:/",
            menuModel: null,
            executeProgram: false
        },
    ]
    property var thirdCategory:
    [
        {
            name: i18n("控制面板"),
			itemText: i18n("控制面板"),
            description: i18n("更改您的计算机设置并自定义其功能。"),
			itemIcon: "preferences-system",
			itemIconFallback: "preferences-desktop",
			executableString: "systemsettings",
			executeProgram: true,
            menuModel: null,
        },
        {
            name: i18n("设备和打印机"),
			itemText: i18n("设备和打印机"),
            description: i18n("查看和管理设备、打印机和打印作业"),
			itemIcon: "input_devices_settings",
			itemIconFallback: "printer",
			executableString: "systemsettings kcm_printer_manager",
			executeProgram: true,
            menuModel: null,
        },
        {
            name: i18n("默认程序"),
			itemText: i18n("默认程序"),
            description: i18n("选择用于 Web 浏览、收发电子邮件、播放音乐和其他活动的默认程序。"),
			itemIcon: "preferences-desktop-default-applications",
			itemIconFallback: "application-x-executable",
			executableString: "systemsettings kcm_componentchooser",
			executeProgram: true,
            menuModel: null,
        },
        {
            name: i18n("帮助与支持"),
			itemText: i18n("帮助与支持"),
            description: i18n("查找帮助主题、教程、疑难解答和其他支持服务。"),
			itemIcon: "help-browser",
			itemIconFallback: "system-help",
			executableString: "https://develop.kde.org/docs/",
			executeProgram: false,
            menuModel: null,
        },
        {
            name: i18n("运行"),
			itemText: i18n("运行..."),
            description: i18n("打开一个程序、文件夹、文档或网站。"),
			itemIcon: "krunner",
			itemIconFallback: "system-run",
			executableString: Plasmoid.configuration.defaultRunnerApp,
			executeProgram: true,
            menuModel: null,
        },
        /*{
            name: "Donate",
			itemText: "Donate",
			itemIcon: "favorites",
			itemIconFallback: "emblem-favorite",
			executableString: "https://ko-fi.com/M4M2NJ9PJ",
			executeProgram: false,
            menuModel: null,
        },*/
    ]

}
