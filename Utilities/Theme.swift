import UIKit
import SnapKit

class Theme {
    enum Colors {
        // Primary - Warm Coral
        static let primary = UIColor(hex: "#FF6B6B")
        static let primaryLight = UIColor(hex: "#FF8E8E")
        static let primaryDark = UIColor(hex: "#E65C5C")

        // Secondary - Teal
        static let secondary = UIColor(hex: "#4ECDC4")
        static let secondaryLight = UIColor(hex: "#7EDDD7")
        static let secondaryDark = UIColor(hex: "#3BA99F")

        // Accent - Warm Yellow
        static let accent = UIColor(hex: "#FFE66D")
        static let accentDark = UIColor(hex: "#E6CC5F")

        // Backgrounds (Light mode - warm white)
        static let backgroundLight = UIColor(hex: "#FFFEF9")
        static let backgroundCard = UIColor(hex: "#FFFFFF")
        static let backgroundElevated = UIColor(hex: "#FFF9E6")

        // Dark backgrounds
        static let backgroundDark = UIColor(hex: "#1A1A2E")
        static let backgroundCardDark = UIColor(hex: "#252542")

        // Text
        static let textPrimary = UIColor(hex: "#2D2D2D")
        static let textSecondary = UIColor(hex: "#6B6B80")
        static let textMuted = UIColor(hex: "#9090A5")
        static let textPrimaryDark = UIColor(hex: "#FFFEF9")
        static let textSecondaryDark = UIColor(hex: "#B0B0C0")

        // Semantic
        static let success = UIColor(hex: "#4CAF50")
        static let warning = UIColor(hex: "#FFC107")
        static let error = UIColor(hex: "#F44336")

        // Gradients
        static let coralGradient: [UIColor] = [primary, primaryLight]
        static let tealGradient: [UIColor] = [secondary, secondaryLight]
        static let warmGradient: [UIColor] = [primary, accent]
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    enum CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xl: CGFloat = 24
        static let full: CGFloat = 9999
    }

    enum Shadow {
        static func apply(to view: UIView, opacity: Float = 0.1, radius: CGFloat = 12, offset: CGSize = CGSize(width: 0, height: 4)) {
            view.layer.shadowColor = UIColor.black.cgColor
            view.layer.shadowOpacity = opacity
            view.layer.shadowRadius = radius
            view.layer.shadowOffset = offset
            view.layer.masksToBounds = false
        }

        static func glow(to view: UIView, color: UIColor, radius: CGFloat = 16) {
            view.layer.shadowColor = color.cgColor
            view.layer.shadowOpacity = 0.4
            view.layer.shadowRadius = radius
            view.layer.shadowOffset = .zero
        }
    }

    enum Font {
        static func largeTitle() -> UIFont { return .systemFont(ofSize: 34, weight: .bold) }
        static func title1() -> UIFont { return .systemFont(ofSize: 28, weight: .bold) }
        static func title2() -> UIFont { return .systemFont(ofSize: 22, weight: .semibold) }
        static func title3() -> UIFont { return .systemFont(ofSize: 20, weight: .semibold) }
        static func headline() -> UIFont { return .systemFont(ofSize: 17, weight: .semibold) }
        static func body() -> UIFont { return .systemFont(ofSize: 17, weight: .regular) }
        static func callout() -> UIFont { return .systemFont(ofSize: 16, weight: .regular) }
        static func subhead() -> UIFont { return .systemFont(ofSize: 15, weight: .regular) }
        static func footnote() -> UIFont { return .systemFont(ofSize: 13, weight: .regular) }
        static func caption() -> UIFont { return .systemFont(ofSize: 12, weight: .regular) }
    }
}

extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        self.init(red: r, green: g, blue: b, alpha: 1.0)
    }
}