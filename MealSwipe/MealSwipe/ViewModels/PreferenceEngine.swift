import Foundation

/// Lightweight helper for evaluating whether a recipe matches the user's
/// dietary preferences stored in UserDefaults under "dietaryPreferences".
enum PreferenceEngine {
    static func userPreferences() -> [String] {
        UserDefaults.standard.stringArray(forKey: "dietaryPreferences") ?? []
    }

    static func matches(_ recipe: Recipe) -> Bool {
        let prefs = userPreferences()
        guard !prefs.isEmpty else { return false }
        let tags = recipe.dietaryTags.map { $0.lowercased() }
        return prefs.contains { tags.contains($0.lowercased()) }
    }
}
