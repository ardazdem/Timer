import SwiftUI

extension Font {
    static func Athletics(fontWeight: Font.Weight = .medium, size: CGFloat = 24) -> Font {
        return Font.custom(CustomFont(weight: fontWeight).rawValue, size: size)
    }
}

enum CustomFont: String {
    case regular = "Athletics-Regular"
    case medium = "Athletics-Medium"
    case bold = "Athletics-Bold"
    
    init(weight: Font.Weight) {
        switch weight {
        case .regular:
            self = .regular
        case .medium:
            self = .medium
        case .bold:
            self = .bold
        default:
            self = .medium
        }
    }
}

