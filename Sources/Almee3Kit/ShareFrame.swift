import SwiftUI

// MARK: - بطاقة المشاركة
// الجزء المشترك من بطاقات المشاركة في كل التطبيقات: سطر almee3.com في الأسفل،
// وخلفية كحلية متدرّجة بإطار ذهبي. محتوى البطاقة نفسه يبقى في كل تطبيق.

/// سطر almee3.com أسفل بطاقة المشاركة
public struct Almee3ShareFooter: View {
    private let prefix: String?
    private let size: CGFloat

    /// prefix: نص اختياري قبل الموقع، مثل «تطبيق حديث اليوم»
    public init(prefix: String? = nil, size: CGFloat = 17) {
        self.prefix = prefix
        self.size = size
    }

    public var body: some View {
        Text(verbatim: prefix.map { "\($0) · almee3.com" } ?? "almee3.com")
            .font(.system(size: size, weight: .semibold))
            .foregroundStyle(Almee3Theme.lightGold)
    }
}

public extension View {
    /// خلفية كحلية متدرّجة وإطار ذهبي داخلي لبطاقة المشاركة
    func almee3ShareFrame(cornerRadius: CGFloat = 22, inset: CGFloat = 12) -> some View {
        background(Almee3Theme.backgroundGradient)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Almee3Theme.gold.opacity(0.7), lineWidth: 1.5)
                    .padding(inset)
            )
    }
}
