import Foundation

/// Locale used for SDK UI strings and date stamps.
///
/// UI chrome follows the **device** preferred languages (not `Locale.current`,
/// which on Flutter / RN hosts often mirrors the app's only localization,
/// typically English). An explicit `languageCode` still wins when the studio
/// or host sets it on purpose.
public enum AppwinDisplayLocale {
  public static func locale(languageCode: String?, fallback: Locale = .current) -> Locale {
    if let raw = normalize(languageCode) {
      return Locale(identifier: raw)
    }
    return deviceLocale(fallback: fallback)
  }

  /// Language tag for UI strings. Prefer an explicit code; otherwise the
  /// device preferred language (SDK `fr.lproj` / `en.lproj`).
  public static func uiLanguage(customerLanguage: String?) -> String? {
    if let raw = normalize(customerLanguage) {
      return String(raw.prefix(2))
    }
    return deviceLanguageCode()
  }

  /// Picks the matching `*.lproj` inside an SDK resource bundle.
  public static func bundle(languageCode: String?, resources: Bundle) -> Bundle {
    let resolved = languageCode.flatMap(normalize) ?? deviceLanguageCode()
    if let raw = resolved {
      return lprojBundle(in: resources, codes: [raw, String(raw.prefix(2))]) ?? resources
    }
    let preferred = Bundle.preferredLocalizations(
      from: resources.localizations,
      forPreferences: Locale.preferredLanguages
    )
    return lprojBundle(in: resources, codes: preferred) ?? resources
  }

  // MARK: - Member language (product modules only)

  /// The language the host gave for the member through `identify` or
  /// `updateUser` (ISO 639-1), `nil` when it never gave one.
  package static var memberLanguage: String? {
    IdentityStore.read { $0.memberLanguage }
  }

  /// Picks the `*.lproj` for the SDK's own labels: the member's language when
  /// the module ships it, otherwise the device resolution of
  /// `bundle(languageCode: nil, resources:)` (then English).
  package static func memberBundle(resources: Bundle) -> Bundle {
    bundle(preferring: memberLanguage, resources: resources)
  }

  /// Locale for date stamps beside those labels: the member's language,
  /// otherwise the device's.
  package static func memberLocale(fallback: Locale = .current) -> Locale {
    locale(languageCode: memberLanguage, fallback: fallback)
  }

  /// `languageCode` when `resources` ships it, otherwise the device
  /// resolution. Unlike `bundle(languageCode:resources:)`, a language the
  /// module does not ship falls back to the device, not to the base table.
  package static func bundle(preferring languageCode: String?, resources: Bundle) -> Bundle {
    if let code = isoLanguageCode(languageCode),
       let bundle = lprojBundle(in: resources, codes: [code]) {
      return bundle
    }
    return bundle(languageCode: nil, resources: resources)
  }

  /// Reduces a language tag (`"fr"`, `"en-US"`, `"pt_BR"`) to its ISO 639-1
  /// code, or `nil` when it does not start with one.
  package static func isoLanguageCode(_ raw: String?) -> String? {
    guard let normalized = normalize(raw) else { return nil }
    let primary = normalized.split(separator: "-").first.map(String.init) ?? normalized
    guard primary.count == 2, primary.allSatisfy({ ("a"..."z").contains($0) }) else { return nil }
    return primary
  }

  public static func deviceLanguageCode() -> String? {
    guard let preferred = Locale.preferredLanguages.first else { return nil }
    return normalize(preferred).map { String($0.prefix(2)) }
  }

  private static func deviceLocale(fallback: Locale) -> Locale {
    if let code = deviceLanguageCode() {
      return Locale(identifier: code)
    }
    return fallback
  }

  private static func lprojBundle(in resources: Bundle, codes: [String]) -> Bundle? {
    for code in codes {
      if let path = resources.path(forResource: code, ofType: "lproj"),
         let bundle = Bundle(path: path) {
        return bundle
      }
    }
    return nil
  }

  private static func normalize(_ languageCode: String?) -> String? {
    let trimmed = languageCode?
      .trimmingCharacters(in: .whitespacesAndNewlines)
      .replacingOccurrences(of: "_", with: "-")
      .lowercased()
    guard let trimmed, !trimmed.isEmpty else { return nil }
    return trimmed
  }
}
