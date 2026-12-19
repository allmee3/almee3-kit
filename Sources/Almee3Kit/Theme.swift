import SwiftUI

/// ألوان تطبيقات almee3 الموحّدة: كحلي وذهبي «الأسماء الحسنى».
/// النص ذهبي فاتح لا أبيض، والواجهة داكنة دائمًا (قرار 2026-12-18 و2026-12-19).
public enum Almee3Theme {
    /// خلفية الصفحة — كحلي 0F1E3D
    public static let background = Color(kitHex: 0x0F1E3D)
    /// البطاقات — 17294F
    public static let card = Color(kitHex: 0x17294F)
    /// الحقول والطبقة الثانية — 1E3A6E
    public static let field = Color(kitHex: 0x1E3A6E)
    /// الخطوط الفاصلة والحدود — 2A3F6B
    public static let line = Color(kitHex: 0x2A3F6B)
    /// الذهبي الأساسي — D4AF37
    public static let gold = Color(kitHex: 0xD4AF37)
    /// الذهبي الفاتح — E0BE5C
    public static let lightGold = Color(kitHex: 0xE0BE5C)
    /// لون النص الأساسي (ذهبي فاتح جدًا) — F3E6C6
    public static let ink = Color(kitHex: 0xF3E6C6)
    /// النص الثانوي — AEB9CF
    public static let muted = Color(kitHex: 0xAEB9CF)
    /// تنبيه/خطأ — E8A27A
    public static let warn = Color(kitHex: 0xE8A27A)

    /// لون الأزرار والأيقونات البارزة
    public static let brand = gold
    /// لون الكتابة فوق brand
    public static let onBrand = background

    /// تدرّج الخلفية (من الأعلى للأسفل)
    public static let backgroundGradient = LinearGradient(
        colors: [field, background], startPoint: .top, endPoint: .bottom
    )

    /// خط Amiri إن كان مضمّنًا في التطبيق، وإلا خط النظام
    public static func amiri(_ size: CGFloat, bold: Bool = false) -> Font {
        .custom(bold ? "Amiri-Bold" : "Amiri-Regular", size: size, relativeTo: .body)
    }
}

extension Color {
    /// لون من رقم سداسي عشري، مثل 0xD4AF37 (داخلي حتى لا يتعارض مع دوال التطبيقات)
    init(kitHex hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

public extension View {
    /// خلفية الشاشة الكحلية الموحّدة ووضع داكن دائمًا
    func almee3Screen() -> some View {
        background(Almee3Theme.background.ignoresSafeArea())
            .preferredColorScheme(.dark)
    }
}
