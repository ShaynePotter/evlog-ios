import Foundation

// 优先跟随系统语言（简体中文环境自动使用中文日期与数字格式）
extension Locale {
    static var app: Locale {
        if let preferred = Bundle.main.preferredLocalizations.first,
           preferred.hasPrefix("zh") {
            let region = Locale.current.region?.identifier ?? "CN"
            return Locale(identifier: "zh_Hans_\(region)")
        }
        guard let region = Locale.current.region?.identifier else {
            return Locale(identifier: "en")
        }
        return Locale(identifier: "en_\(region)")
    }
}
