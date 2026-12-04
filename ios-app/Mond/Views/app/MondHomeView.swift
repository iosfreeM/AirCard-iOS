//
//  MondHomeView.swift
//  AirCard-iOS — embedded "MAVIK" module
//
//  New iOS-26-styled home screen. No "mond" or developer branding here —
//  credits live in the project's GitHub repository instead.
//

import SwiftUI
import PartyUI

struct MondHomeView: View {
    @EnvironmentObject var state: AppState
    @AppStorage("ignore_failure") private var ignore_failure = false

    @State private var show_settings: Bool = false
    @State private var show_respring_confirm: Bool = false
    var onClose: (() -> Void)? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    deviceCard

                    NavigationLink {
                        GestaltView()
                    } label: {
                        MavikRow(symbol: "cpu", title: "MobileGestalt",
                                 subtitle: "Spoof device model and identity flags",
                                 busy: state.granting_mg,
                                 showChevron: !state.granting_mg)
                    }
                    .buttonStyle(.plain)
                    .disabled(!((state.mg_granted == true) || ignore_failure))
                    .opacity(((state.mg_granted == true) || ignore_failure) ? 1 : 0.45)

                    NavigationLink {
                        MavikAirLiftMenu()
                    } label: {
                        MavikRow(symbol: "airplane", title: "AirLift",
                                 subtitle: "Wallet cards, passcode themes, animated wallpapers")
                    }
                    .buttonStyle(.plain)

                    Button {
                        show_respring_confirm = true
                    } label: {
                        MavikRow(symbol: "arrow.clockwise", title: "Respring", showChevron: false)
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 32)
            }
            .mavikScreen()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if let onClose {
                        Button(action: onClose) {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: 22))
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        show_settings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(MavikTheme.accent)
                    }
                }
            }
            .confirmationDialog("Respring now?", isPresented: $show_respring_confirm, titleVisibility: .visible) {
                Button("Respring") { state.respring() }
                Button("Cancel", role: .cancel) {}
            }
            .sheet(isPresented: $show_settings) {
                SettingsView()
            }
        }
    }

    private var header: some View {
        Text("MAVIK")
            .font(.system(size: 34, weight: .bold, design: .default))
            .padding(.top, 8)
    }

    private var deviceCard: some View {
        HStack(spacing: 16) {
            Image(systemName: "iphone")
                .font(.system(size: 40, weight: .regular))
                .foregroundStyle(MavikTheme.accent)
                .frame(width: 56)
            VStack(alignment: .leading, spacing: 3) {
                Text(hubDeviceModel())
                    .font(.title3.weight(.semibold))
                Text("iOS \(UIDevice.current.systemVersion)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(16)
        .mavikPlate()
    }
}

/// AirLift: wallet card skins, passcode keypad themes, animated wallpapers —
/// the three features AirCard's own AirLift engine powers.
struct MavikAirLiftMenu: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                NavigationLink {
                    WalletCardsTab()
                } label: {
                    MavikRow(symbol: "creditcard.fill", title: "Wallet Cards",
                             subtitle: "Custom skins for Apple Pay cards")
                }
                .buttonStyle(.plain)

                NavigationLink {
                    PasscodeThemeTab()
                } label: {
                    MavikRow(symbol: "circle.grid.3x3.fill", title: "Passcode Themes",
                             subtitle: "Create your own passcode keypad style")
                }
                .buttonStyle(.plain)

                NavigationLink {
                    TendiesView()
                } label: {
                    MavikRow(symbol: "photo.stack.fill", title: "Animated Wallpapers",
                             subtitle: "Import .tendies packs and reset collections")
                }
                .buttonStyle(.plain)
            }
            .padding(18)
        }
        .mavikScreen()
        .navigationTitle("AirLift")
        .navigationBarTitleDisplayMode(.inline)
    }
}


/// Root wrapper presented by ContentView's full-screen Mond cover.
struct MondRootView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        MondHomeView(onClose: { dismiss() })
            .environmentObject(AppState.shared)
    }
}
