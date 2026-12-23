import Foundation
import Security

/// The address is an ordinary preference. The token is kept in the Keychain.
enum HomeSettings {
    private static let addressKey = "serverAddress"
    private static let query: [String: Any] = [
        kSecClass as String: kSecClassGenericPassword,
        kSecAttrService as String: "claude-code-apple-tv",
        kSecAttrAccount as String: "home-token",
    ]

    static var address: String {
        get { UserDefaults.standard.string(forKey: addressKey) ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: addressKey) }
    }

    static var token: String {
        var search = query
        search[kSecReturnData as String] = true
        var item: CFTypeRef?
        guard SecItemCopyMatching(search as CFDictionary, &item) == errSecSuccess,
              let data = item as? Data
        else { return "" }
        return String(decoding: data, as: UTF8.self)
    }

    /// Returns false when the Keychain refuses to store the token.
    static func saveToken(_ token: String) -> Bool {
        SecItemDelete(query as CFDictionary)
        if token.isEmpty { return true }
        var item = query
        item[kSecValueData as String] = Data(token.utf8)
        item[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        return SecItemAdd(item as CFDictionary, nil) == errSecSuccess
    }
}
