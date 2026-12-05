//
//  MavikTheme.swift
//  AirCard-iOS — embedded "MAVIK" module (formerly "mond")
//
//  iOS 26 styled design system: system font, SF Symbols, native blue accent,
//  light / dark / system appearance, translucent "glass" plates.
//

import SwiftUI

enum MavikAppearance: String, CaseIterable, Identifiable {
    case light, dark, system
    var id: String { rawValue }

    var label: LocalizedStringKey {
        switch self {
        case .light: return tk("Light")
        case .dark: return tk("Dark")
        case .system: return tk("System")
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }
}

enum MavikTheme {
    static let appearanceKey = "mavik.appearance"

    /// Apple's own system blue — used for every accent, toggle and tint.
    static let accent = Color.blue

    /// A plate styled like an iOS 26 glass card: a translucent material with
    /// a soft stroke, adapting automatically to light, dark, or system mode.
    static func plate(cornerRadius: CGFloat = 20) -> some ShapeStyle {
        .regularMaterial
    }

    static let plateStroke = Color.primary.opacity(0.06)
}

extension View {
    /// Applies the MAVIK glass-plate look used throughout the module.
    func mavikPlate(cornerRadius: CGFloat = 20) -> some View {
        self
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(MavikTheme.plateStroke, lineWidth: 1)
            )
    }

    /// The module's full-screen background: the system grouped background.
    func mavikScreen() -> some View {
        self
            .scrollContentBackground(.hidden)
            .background(Color(uiColor: .systemGroupedBackground).ignoresSafeArea())
    }

    /// Resolves the stored appearance (Light / Dark / System) into a
    /// `.preferredColorScheme` for this view's subtree.
    func mavikAppearance() -> some View {
        modifier(MavikAppearanceModifier())
    }
}

private struct MavikAppearanceModifier: ViewModifier {
    @AppStorage(MavikTheme.appearanceKey) private var appearanceRaw: String = MavikAppearance.system.rawValue

    func body(content: Content) -> some View {
        content.preferredColorScheme((MavikAppearance(rawValue: appearanceRaw) ?? .system).colorScheme)
    }
}

/// A round tile icon, e.g. for MobileGestalt / AirLift / Respring rows.
struct MavikTile: View {
    let symbol: String
    var tint: Color = MavikTheme.accent

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(tint.gradient)
            Image(systemName: symbol)
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(.white)
        }
        .frame(width: 44, height: 44)
    }
}

/// A standard MAVIK row: icon, title, subtitle, optional chevron or spinner.
struct MavikRow: View {
    let symbol: String
    var tint: Color = MavikTheme.accent
    let title: LocalizedStringKey
    var subtitle: LocalizedStringKey? = nil
    var busy: Bool = false
    var showChevron: Bool = true

    var body: some View {
        HStack(spacing: 14) {
            MavikTile(symbol: symbol, tint: tint)
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.body.weight(.semibold))
                if let subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }
            }
            Spacer(minLength: 8)
            if busy {
                ProgressView()
            } else if showChevron {
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(14)
        .mavikPlate()
        .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

/// The circular avatar shown next to "Mtech Developer" in Settings.
/// Add the image to Assets.xcassets as "MtechAvatar" (the ghost artwork);
/// this falls back to a plain ghost glyph until that asset exists.
struct MtechAvatar: View {
    var body: some View {
        if UIImage(named: "MtechAvatar") != nil {
            Image("MtechAvatar")
                .resizable()
                .scaledToFill()
                .frame(width: 40, height: 40)
                .clipShape(Circle())
        } else {
            ZStack {
                Circle().fill(Color.black)
                Text("👻").font(.system(size: 20))
            }
            .frame(width: 40, height: 40)
        }
    }
}
