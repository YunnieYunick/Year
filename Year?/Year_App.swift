//
//  Year_App.swift
//  Year?
//

import SwiftUI
import UIKit

@main
struct YearIconAppApp: App {
    init() {
        updateIconForCurrentYear()
        openGoogleOnLaunch()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
    
    func updateIconForCurrentYear() {
        print("iOSバージョン: \(UIDevice.current.systemVersion)")
        
        let calendar = Calendar(identifier: .japanese)
        let year = calendar.component(.year, from: Date())
        
        print("現在の令和年: \(year)")
        let iconName = "Icon\(year)"
        print("設定するアイコン名: \(iconName)")
        
        if UIApplication.shared.supportsAlternateIcons {
            print("代替アイコン機能: サポートされています")
            UIApplication.shared.setAlternateIconName(iconName) { error in
                if let error = error {
                    print("❌ アイコン変更エラー: \(error.localizedDescription)")
                } else {
                    print("✅ アイコン変更リクエスト成功")
                }
            }
        } else {
            print("❌ 代替アイコン機能: サポートされていません")
        }
    }
    
    func openGoogleOnLaunch() {
        if let url = URL(string: "https://www.google.com") {
            UIApplication.shared.open(url)
        }
    }
}
