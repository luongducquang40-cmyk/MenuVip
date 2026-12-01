
import SwiftUI

enum AppTheme {
    static let background = Color(hex: "090B10")
    static let surface = Color(hex: "141821")
    static let surfaceLight = Color(hex: "1C2230")
    static let gold = Color(hex: "D8AD55")
    static let goldLight = Color(hex: "F1D18A")
    static let text = Color(hex: "F5F5F7")
    static let secondaryText = Color(hex: "9299A8")
    static let danger = Color(hex: "EF6262")
    static let success = Color(hex: "56C995")

    static let gradient = LinearGradient(
        colors: [goldLight, gold, Color(hex: "8E652B")],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

extension Color {
    init(hex: String) {
        let value = UInt64(hex, radix: 16) ?? 0
        self.init(
            .sRGB,
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255,
            opacity: 1
        )
    }
}
