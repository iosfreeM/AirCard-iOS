//
//  MondHomeView.swift
//  AirCard-iOS — embedded "mond" module
//
//  Restyled version of mond's own ContentView, reusing AirCard's bento/
//  card design system (Theme, HubColors, hubCard()) instead of mond's
//  original plain List screen.
//

import SwiftUI
import PartyUI

struct MondHomeView: View {
    @EnvironmentObject var state: AppState
    @AppStorage("ignore_failure") private var ignore_failure = false

    @State private var show_settings: Bool = false
    @State private var show_log: Bool = false
    var onClose: (() -> Void)? = nil

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header

                    HubSectionTitle(symbol: "paintbrush", title: "Tweaks")
                    VStack(spacing: 12) {
                        mondRow(symbol: "cpu", colors: HubColors.blue,
                                title: "MobileGestalt",
                                subtitle: "Spoof device model and identity flags",
                                busy: state.granting_mg,
                                enabled: (state.mg_granted == true) || ignore_failure) {
                            GestaltView()
                        }
                        mondRow(symbol: "photo.stack.fill", colors: HubColors.teal,
                                title: "PosterBoard",
                                subtitle: "Animated lock screen wallpapers",
                                busy: state.granting_pb,
                                enabled: (state.pb_granted == true) || ignore_failure) {
                            PosterView()
                        }
                        mondRow(symbol: "house.fill", colors: HubColors.orange,
                                title: "HouseArrest",
                                subtitle: "Browse and manage app containers",
                                busy: state.granting_apps,
                                enabled: (state.apps_granted == true) || ignore_failure) {
                            SantanderView()
                        }
                    }

                    HubSectionTitle(symbol: "wrench.and.screwdriver", title: "Advanced")
                    mondRow(symbol: "externaldrive.badge.wrench", colors: HubColors.green,
                            title: "CacheExtra Fields",
                            subtitle: "Only if you know what you're doing — this can break things irreversibly",
                            busy: false, enabled: true) {
                        CEView()
                    }

                    HubSectionTitle(symbol: "apple.terminal", title: "Logs")
                    Button {
                        show_log = true
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "apple.terminal")
                                .foregroundStyle(Theme.accent)
                            Text("Open log console")
                                .font(.system(size: 15, weight: .semibold))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.footnote.bold())
                                .foregroundStyle(.tertiary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 14)
                        .hubCard()
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 32)
            }
            .airScreen()
            .toolbar(.hidden, for: .navigationBar)
            .sheet(isPresented: $show_settings) {
                SettingsView()
            }
            .sheet(isPresented: $show_log) {
                NavigationStack {
                    ScrollView {
                        LogView()
                            .modifier(TerminalPlatter())
                            .padding(16)
                    }
                    .airScreen()
                    .navigationTitle("Logs")
                    .navigationBarTitleDisplayMode(.inline)
                }
                .tint(Theme.accent)
                .preferredColorScheme(.dark)
            }
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("mond")
                    .font(.system(size: 30, weight: .black, design: .monospaced))
                Text("by roooot · embedded in AirCard")
                    .font(.system(size: 12, weight: .semibold, design: .monospaced))
                    .foregroundStyle(.secondary)
            }
            Spacer()
            HStack(spacing: 10) {
                Button {
                    show_settings = true
                } label: {
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 44, height: 44)
                        .background(Circle().fill(Theme.card))
                        .overlay(Circle().stroke(Theme.stroke, lineWidth: 1))
                }
                .buttonStyle(.plain)
                if let onClose {
                    Button(action: onClose) {
                        Image(systemName: "xmark")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(Color.primary)
                            .frame(width: 44, height: 44)
                            .background(Circle().fill(Theme.card))
                            .overlay(Circle().stroke(Theme.stroke, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.top, 24)
        .padding(.horizontal, 2)
    }

    @ViewBuilder
    private func mondRow<Destination: View>(symbol: String, colors: [Color],
                                             title: String, subtitle: String,
                                             busy: Bool, enabled: Bool,
                                             @ViewBuilder destination: @escaping () -> Destination) -> some View {
        NavigationLink {
            destination()
        } label: {
            HStack(spacing: 14) {
                HubTile(symbol: symbol, colors: colors)
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.headline)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }
                Spacer(minLength: 8)
                if busy {
                    ProgressView()
                } else {
                    Image(systemName: "chevron.right")
                        .font(.footnote.bold())
                        .foregroundStyle(.tertiary)
                }
            }
            .padding(14)
            .hubCard()
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .opacity(enabled ? 1 : 0.45)
    }
}
