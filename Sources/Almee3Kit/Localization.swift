import Foundation

/// نصوص المكتبة نفسها (من Resources/Localizable.xcstrings)
func kitText(_ key: String.LocalizationValue) -> String {
    String(localized: key, bundle: .module)
}

/// اللغة الحالية للتطبيق: عربي أو إنجليزي، حسب لغة الجهاز وما يدعمه التطبيق
public enum Almee3Language {
    public static var isArabic: Bool {
        (Bundle.main.preferredLocalizations.first ?? "ar").hasPrefix("ar")
    }
}
