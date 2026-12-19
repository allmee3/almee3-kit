import Foundation

/// نصوص المكتبة نفسها (من Resources/Localizable.xcstrings).
/// language: «ar» أو «en» لفرض لغة (للتطبيقات التي فيها اختيار لغة داخلي مثل «الأذان»)، وإلا لغة الجهاز.
func kitText(_ key: String, language: String? = nil) -> String {
    if let language,
       let path = Bundle.module.path(forResource: language, ofType: "lproj"),
       let bundle = Bundle(path: path) {
        return bundle.localizedString(forKey: key, value: nil, table: nil)
    }
    return Bundle.module.localizedString(forKey: key, value: nil, table: nil)
}

/// اللغة الحالية للتطبيق: عربي أو إنجليزي، حسب لغة الجهاز وما يدعمه التطبيق
public enum Almee3Language {
    public static var isArabic: Bool {
        (Bundle.main.preferredLocalizations.first ?? "ar").hasPrefix("ar")
    }
}
