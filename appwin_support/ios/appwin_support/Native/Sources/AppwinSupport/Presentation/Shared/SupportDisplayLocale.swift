import Foundation
import AppwinCore

/// Locale and label language for the messenger.
///
/// Thin wrapper over [AppwinDisplayLocale] so Support call sites keep a
/// product-scoped name. Without an explicit language, the member's language
/// comes first: the one the host gave through `AppwinCore.identify` /
/// `updateUser` (an app with its own language picker, on a phone set to
/// another one), when Support ships it; then the device language.
enum SupportDisplayLocale {
  static func locale(languageCode: String?, fallback: Locale = .current) -> Locale {
    if languageCode == nil, let member = shippedMemberLanguage() {
      return Locale(identifier: member)
    }
    return AppwinDisplayLocale.locale(languageCode: languageCode, fallback: fallback)
  }

  static func uiLanguage(customerLanguage: String?) -> String? {
    if customerLanguage == nil, let member = shippedMemberLanguage() {
      return member
    }
    return AppwinDisplayLocale.uiLanguage(customerLanguage: customerLanguage)
  }

  static func bundle(languageCode: String?, resources: Bundle) -> Bundle {
    if languageCode == nil {
      return AppwinDisplayLocale.memberBundle(resources: resources)
    }
    return AppwinDisplayLocale.bundle(languageCode: languageCode, resources: resources)
  }

  static func deviceLanguageCode() -> String? {
    AppwinDisplayLocale.deviceLanguageCode()
  }

  /// Languages Support ships labels for (`en.lproj`, `fr.lproj`).
  static let labelLanguages: Set<String> = ["en", "fr"]

  /// The member's language when Support ships labels for it, otherwise `nil`.
  static func shippedMemberLanguage(
    _ memberLanguage: String? = AppwinDisplayLocale.memberLanguage
  ) -> String? {
    guard let code = AppwinDisplayLocale.isoLanguageCode(memberLanguage),
          labelLanguages.contains(code) else { return nil }
    return code
  }
}
