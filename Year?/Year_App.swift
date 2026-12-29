//
//  Year_App.swift
//  Year?
//

import SwiftUI
import UIKit

@main
struct YearIconAppApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}

private struct RootView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var hasOpenedGoogle = false
    @State private var isUpdatingIcon = false

    var body: some View {
        ContentView()
            .onChange(of: scenePhase, initial: true) { _, newPhase in
                guard newPhase == .active else { return }
                updateIconAndOpenGoogle()
            }
    }

    private func updateIconAndOpenGoogle() {
        print("iOSバージョン: \(UIDevice.current.systemVersion)")

        let calendar = Calendar(identifier: .japanese)
        let year = calendar.component(.year, from: Date())

        print("現在の令和年: \(year)")
        let iconName = "Icon\(year)"
        print("設定するアイコン名: \(iconName)")

        guard UIApplication.shared.supportsAlternateIcons else {
            print("❌ 代替アイコン機能: サポートされていません")
            openGoogleIfNeeded()
            return
        }

        print("代替アイコン機能: サポートされています")

        if UIApplication.shared.alternateIconName == iconName {
            print("✅ アイコンは既に \(iconName) です")
            openGoogleIfNeeded()
            return
        }

        guard !isUpdatingIcon else { return }
        isUpdatingIcon = true

        UIApplication.shared.setAlternateIconName(iconName) { error in
            if let error = error {
                print("❌ アイコン変更エラー: \(error.localizedDescription)")
            } else {
                print("✅ アイコン変更リクエスト成功")
            }
            DispatchQueue.main.async {
                isUpdatingIcon = false
                openGoogleIfNeeded()
            }
        }
    }

    private func openGoogleIfNeeded() {
        guard !hasOpenedGoogle else { return }
        hasOpenedGoogle = true
        openGoogleOnLaunch()
    }

    private func openGoogleOnLaunch() {
        if let url = URL(string: "https://www.google.com") {
            UIApplication.shared.open(url)
        }
    }
}
