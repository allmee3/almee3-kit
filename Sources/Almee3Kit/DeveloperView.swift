import SwiftUI
#if canImport(UIKit)
import UIKit
#endif
#if os(iOS)
import MessageUI
#endif

// MARK: - عن المطوّر
// صفحة هوية المطوّر الموحّدة لكل تطبيقات عبدالله اللميع (المرجع: apple/هوية المطور.md).
// بالعربي والإنجليزي حسب لغة الجهاز.

/// صفحة «عن المطوّر».
/// - titleFont: الخط الفني للاسم و«لا إله إلا الله» (افتراضيًا Amiri إن كان مضمّنًا في التطبيق).
/// - appIcon: صورة أيقونة التطبيق. إن تُركت تُقرأ من Assets باسم DevIcon، وإلا من أيقونة التطبيق.
/// - language: «ar» أو «en» لفرض اللغة (للتطبيقات التي فيها اختيار لغة داخلي)، وإلا لغة الجهاز.
public struct Almee3DeveloperView: View {
    @Environment(\.openURL) private var openURL
    @State private var showMail = false

    private let titleFont: (CGFloat) -> Font
    private let appIcon: Image?
    private let language: String?

    public init(titleFont: ((CGFloat) -> Font)? = nil, appIcon: Image? = nil, language: String? = nil) {
        self.titleFont = titleFont ?? { Almee3Theme.amiri($0) }
        self.appIcon = appIcon
        self.language = language
    }

    private func t(_ key: String) -> String { kitText(key, language: language) }

    static let email = "almee3@almee3.com"
    static let storeURL = URL(string: "https://apps.apple.com/developer/id6839996679")!
    static let siteURL = URL(string: "https://almee3.com")!
    static let whatsapp = "96565805555"

    private var appName: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
            ?? Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String ?? ""
    }
    private var subject: String {
        String(format: t("dev.subject"), appName)
    }

    public var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(spacing: 14) {
                    DevAppIcon(image: appIcon)
                    Text(verbatim: t("dev.name"))
                        .font(titleFont(28))
                        .foregroundStyle(Almee3Theme.brand)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.top, 16)

                #if os(iOS)
                VStack(spacing: 0) {
                    row(icon: "envelope.fill", title: t("dev.contact"),
                        value: t("dev.contact.sub"), divider: true) { contact() }
                    row(icon: "message.fill", title: "WhatsApp",
                        value: t("dev.whatsapp.sub"), divider: true) { openWhatsApp() }
                    row(icon: "square.grid.2x2.fill", title: t("dev.apps"),
                        value: t("dev.apps.sub"), divider: true) { openURL(Self.storeURL) }
                    row(icon: "globe", title: t("dev.site"),
                        value: "almee3.com", divider: false) { openURL(Self.siteURL) }
                }
                .modifier(DevCard())
                #else
                // Apple TV: لا بريد ولا روابط، يظهر الموقع فقط
                Text(verbatim: "almee3.com")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Almee3Theme.ink)
                #endif

                HStack(spacing: 12) {
                    dash
                    Text(verbatim: "لا إله إلا الله")
                        .font(titleFont(22))
                        .foregroundStyle(Almee3Theme.brand)
                    dash
                }
                .padding(.top, 4)
                .padding(.bottom, 30)
            }
            .padding(.horizontal, 16)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .almee3Screen()
        .navigationTitle(t("dev.title"))
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showMail) {
            DevMailView(to: Self.email, subject: subject)
                .ignoresSafeArea()
        }
        #endif
    }

    private var dash: some View {
        DevLine()
            .stroke(Almee3Theme.gold, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
            .frame(width: 34, height: 2)
    }

    #if os(iOS)
    private func row(icon: String, title: String, value: String,
                     divider: Bool, action: @escaping () -> Void) -> some View {
        VStack(spacing: 0) {
            Button(action: action) {
                HStack(spacing: 12) {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Almee3Theme.onBrand)
                        .frame(width: 36, height: 36)
                        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Almee3Theme.brand))
                    VStack(alignment: .leading, spacing: 2) {
                        Text(verbatim: title)
                            .font(.body.weight(.semibold))
                            .foregroundStyle(Almee3Theme.ink)
                        Text(verbatim: value)
                            .font(.caption)
                            .foregroundStyle(Almee3Theme.muted)
                            .lineLimit(1)
                    }
                    Spacer(minLength: 8)
                    Image(systemName: "chevron.forward")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(Almee3Theme.muted)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 11)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            if divider {
                Rectangle().fill(Almee3Theme.line).frame(height: 1).padding(.leading, 62)
            }
        }
    }

    /// واتساب مباشرة، وإلا wa.me في المتصفح (لا يحتاج LSApplicationQueriesSchemes)
    private func openWhatsApp() {
        guard let app = URL(string: "whatsapp://send?phone=\(Self.whatsapp)"),
              let web = URL(string: "https://wa.me/\(Self.whatsapp)") else { return }
        UIApplication.shared.open(app, options: [:]) { opened in
            if !opened { UIApplication.shared.open(web) }
        }
    }

    /// صفحة رسالة داخل التطبيق (البريد يظهر فيها فقط)، وإلا تطبيق البريد
    private func contact() {
        if MFMailComposeViewController.canSendMail() {
            showMail = true
        } else {
            let q = subject.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            if let url = URL(string: "mailto:\(Self.email)?subject=\(q)") { openURL(url) }
        }
    }
    #endif
}

#if os(iOS)
/// نافذة كتابة رسالة جديدة إلى المطوّر
private struct DevMailView: UIViewControllerRepresentable {
    let to: String
    let subject: String
    @Environment(\.dismiss) private var dismiss

    func makeCoordinator() -> Coordinator { Coordinator(dismiss: dismiss) }

    func makeUIViewController(context: Context) -> MFMailComposeViewController {
        let vc = MFMailComposeViewController()
        vc.setToRecipients([to])
        vc.setSubject(subject)
        vc.mailComposeDelegate = context.coordinator
        return vc
    }

    func updateUIViewController(_ vc: MFMailComposeViewController, context: Context) {}

    final class Coordinator: NSObject, MFMailComposeViewControllerDelegate {
        let dismiss: DismissAction
        init(dismiss: DismissAction) { self.dismiss = dismiss }
        func mailComposeController(_ controller: MFMailComposeViewController,
                                   didFinishWith result: MFMailComposeResult, error: Error?) {
            dismiss()
        }
    }
}
#endif

private struct DevCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Almee3Theme.card))
            .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(Almee3Theme.line, lineWidth: 1))
    }
}

private struct DevLine: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: 0, y: rect.midY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        return p
    }
}

/// أيقونة التطبيق: الصورة الممرَّرة، أو DevIcon من Assets، أو أيقونة التطبيق
private struct DevAppIcon: View {
    let image: Image?

    var body: some View {
        Group {
            if let image {
                image.resizable().scaledToFill()
            } else if let ui = Self.bundleIcon {
                Image(uiImage: ui).resizable().scaledToFill()
            } else {
                RoundedRectangle(cornerRadius: 24, style: .continuous).fill(Almee3Theme.brand)
            }
        }
        .frame(width: 104, height: 104)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 24, style: .continuous).stroke(Almee3Theme.line, lineWidth: 1))
        .shadow(color: .black.opacity(0.15), radius: 10, y: 5)
        .accessibilityHidden(true)
    }

    static var bundleIcon: UIImage? {
        if let dev = UIImage(named: "DevIcon") { return dev }
        if let icons = Bundle.main.object(forInfoDictionaryKey: "CFBundleIcons") as? [String: Any],
           let primary = icons["CFBundlePrimaryIcon"] as? [String: Any],
           let files = primary["CFBundleIconFiles"] as? [String] {
            for name in files.reversed() {
                if let image = UIImage(named: name) { return image }
            }
        }
        return UIImage(named: "AppIcon")
    }
}
