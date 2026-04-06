import SwiftUI

/// Cuisine → accent color used as the base of the placeholder gradient.
enum CuisineColor {
    static func color(for cuisine: String) -> Color {
        switch cuisine {
        case "Italian":        return Color(red: 0.80, green: 0.22, blue: 0.18)  // tomato red
        case "Japanese":       return Color(red: 0.95, green: 0.36, blue: 0.45)  // sakura pink
        case "Mexican":        return Color(red: 0.95, green: 0.55, blue: 0.12)  // chili orange
        case "Chinese":        return Color(red: 0.82, green: 0.12, blue: 0.18)  // lantern red
        case "Indian":         return Color(red: 0.95, green: 0.60, blue: 0.10)  // turmeric
        case "American":       return Color(red: 0.78, green: 0.30, blue: 0.22)  // bbq brown-red
        case "Thai":           return Color(red: 0.36, green: 0.72, blue: 0.40)  // thai basil green
        case "Mediterranean":  return Color(red: 0.20, green: 0.55, blue: 0.78)  // aegean blue
        case "Korean":         return Color(red: 0.88, green: 0.28, blue: 0.30)  // gochujang red
        case "French":         return Color(red: 0.48, green: 0.36, blue: 0.70)  // lavender
        case "Vietnamese":     return Color(red: 0.30, green: 0.68, blue: 0.55)  // herbal teal
        case "Greek":          return Color(red: 0.18, green: 0.50, blue: 0.82)  // santorini blue
        case "Spanish":        return Color(red: 0.92, green: 0.42, blue: 0.20)  // saffron
        case "Middle Eastern": return Color(red: 0.72, green: 0.45, blue: 0.18)  // cumin
        case "Moroccan":       return Color(red: 0.78, green: 0.32, blue: 0.28)  // harissa
        case "Turkish":        return Color(red: 0.60, green: 0.20, blue: 0.38)  // pomegranate
        case "Indonesian":     return Color(red: 0.82, green: 0.52, blue: 0.18)  // satay
        case "Brazilian":      return Color(red: 0.18, green: 0.60, blue: 0.36)  // jungle green
        case "Peruvian":       return Color(red: 0.90, green: 0.48, blue: 0.20)  // aji amarillo
        case "Ethiopian":      return Color(red: 0.68, green: 0.28, blue: 0.20)  // berbere
        case "British":        return Color(red: 0.28, green: 0.40, blue: 0.55)  // slate
        case "German":         return Color(red: 0.55, green: 0.38, blue: 0.20)  // beer amber
        case "Caribbean":      return Color(red: 0.98, green: 0.62, blue: 0.10)  // mango
        default:               return Color(red: 0.50, green: 0.50, blue: 0.50)
        }
    }
}

/// Pick an SF Symbol for a recipe based on its `imageName` hint and common keywords.
enum RecipeSymbol {
    static func symbol(for recipe: Recipe) -> String {
        let hint = (recipe.imageName + " " + recipe.unsplashQuery + " " + recipe.name).lowercased()

        // Keyword → SF Symbol map (order matters — most specific first).
        let keywordMap: [(String, String)] = [
            ("salmon",   "fish.fill"),
            ("tuna",     "fish.fill"),
            ("shrimp",   "fish.fill"),
            ("fish",     "fish.fill"),
            ("sushi",    "fish.fill"),
            ("soup",     "mug.fill"),
            ("ramen",    "mug.fill"),
            ("pho",      "mug.fill"),
            ("stew",     "mug.fill"),
            ("curry",    "mug.fill"),
            ("pasta",    "takeoutbag.and.cup.and.straw.fill"),
            ("noodle",   "takeoutbag.and.cup.and.straw.fill"),
            ("pizza",    "circle.grid.cross.fill"),
            ("burger",   "takeoutbag.and.cup.and.straw.fill"),
            ("taco",     "takeoutbag.and.cup.and.straw.fill"),
            ("burrito",  "takeoutbag.and.cup.and.straw.fill"),
            ("sandwich", "takeoutbag.and.cup.and.straw.fill"),
            ("wrap",     "takeoutbag.and.cup.and.straw.fill"),
            ("salad",    "leaf.fill"),
            ("vegetable","leaf.fill"),
            ("veggie",   "leaf.fill"),
            ("tofu",     "leaf.fill"),
            ("chicken",  "flame.fill"),
            ("beef",     "flame.fill"),
            ("steak",    "flame.fill"),
            ("pork",     "flame.fill"),
            ("lamb",     "flame.fill"),
            ("grill",    "flame.fill"),
            ("bbq",      "flame.fill"),
            ("roast",    "flame.fill"),
            ("rice",     "bowl.fill"),
            ("bowl",     "bowl.fill"),
            ("bread",    "square.stack.3d.up.fill"),
            ("cake",     "birthday.cake.fill"),
            ("dessert",  "birthday.cake.fill"),
            ("pancake",  "circle.circle.fill"),
            ("egg",      "oval.fill"),
            ("smoothie", "cup.and.saucer.fill"),
            ("coffee",   "cup.and.saucer.fill"),
            ("tea",      "cup.and.saucer.fill"),
        ]

        for (keyword, symbol) in keywordMap where hint.contains(keyword) {
            return symbol
        }

        // Fallback by mood category.
        switch recipe.moodCategory {
        case .healthy:     return "leaf.fill"
        case .quick:       return "bolt.fill"
        case .comforting:  return "flame.fill"
        case .adventurous: return "globe.americas.fill"
        }
    }
}

/// Bundled, network-free recipe image placeholder. Renders a cuisine + mood
/// gradient with an SF Symbol overlay representing the dish type.
struct RecipeImageView: View {
    let recipe: Recipe
    let height: CGFloat
    var width: CGFloat? = nil
    var cornerRadius: CGFloat = 0

    var body: some View {
        let cuisine = CuisineColor.color(for: recipe.cuisine)
        let mood = recipe.moodCategory.color
        let symbol = RecipeSymbol.symbol(for: recipe)

        ZStack {
            // Base diagonal gradient from cuisine → mood → dark.
            LinearGradient(
                colors: [
                    cuisine.opacity(0.95),
                    Color.blend(cuisine, mood, t: 0.5).opacity(0.85),
                    mood.opacity(0.75),
                    Color.black.opacity(0.55)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Soft radial highlight in the upper-left for depth.
            RadialGradient(
                colors: [Color.white.opacity(0.22), Color.clear],
                center: .topLeading,
                startRadius: 5,
                endRadius: max(height, width ?? height) * 0.9
            )
            .blendMode(.plusLighter)

            // Subtle dark vignette along the bottom.
            LinearGradient(
                colors: [Color.clear, Color.black.opacity(0.35)],
                startPoint: .center,
                endPoint: .bottom
            )

            // Symbol sizing scales with container height.
            Image(systemName: symbol)
                .font(.system(size: max(height * 0.32, 18), weight: .semibold))
                .foregroundStyle(Color.white.opacity(0.92))
                .shadow(color: Color.black.opacity(0.4), radius: 6, x: 0, y: 3)
        }
        .frame(width: width, height: height)
        .clipped()
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
}

private extension Color {
    /// Linear blend between two colors in sRGB space (coarse but fine for placeholders).
    static func blend(_ a: Color, _ b: Color, t: Double) -> Color {
        let ua = UIColor(a)
        let ub = UIColor(b)
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        ua.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        ub.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        let tt = CGFloat(t)
        return Color(
            red:   Double(r1 + (r2 - r1) * tt),
            green: Double(g1 + (g2 - g1) * tt),
            blue:  Double(b1 + (b2 - b1) * tt)
        )
    }
}
