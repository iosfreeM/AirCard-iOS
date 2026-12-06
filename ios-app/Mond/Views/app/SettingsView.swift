//
//  SettingsView.swift
//  AirCard-iOS — embedded "MAVIK" module
//

import SwiftUI
import PartyUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var state = AppState.shared

    @AppStorage("method") private var method: String = "worse_query"
    @AppStorage("ka_on") private var ka_on = true
    @AppStorage("token") private var token: String = ""
    @AppStorage("dismiss_after_import") private var dismiss_after_import = false
    @AppStorage("atomic_write") private var atomic_write = true
    @AppStorage("ignore_failure") private var ignore_failure = false
    @AppStorage(MavikTheme.appearanceKey) private var appearanceRaw: String = MavikAppearance.system.rawValue

    @State private var show_log: Bool = false

    var valid: Bool {
        (sandbox_extension_consume(token) ?? -1) >= 0
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Link(destination: URL(string: "https://t.me/mtech2027")!) {
                        HStack(spacing: 12) {
                            MtechAvatar()
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Mtech Developer")
                                    .font(.headline)
                                Text("t.me/mtech2027")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .fontWeight(.semibold)
                                .foregroundStyle(.tertiary)
                                .imageScale(.small)
                        }
                    }
                    .foregroundStyle(.primary)
                }

                Section {
                    Picker("Appearance", selection: $appearanceRaw) {
                        ForEach(MavikAppearance.allCases) { option in
                            Text(option.label).tag(option.rawValue)
                        }
                    }
                    .pickerStyle(.segmented)
                } header: {
                    Label("Appearance", systemImage: "circle.lefthalf.filled")
                }

                Section {
                    NavigationLink {
                        LogsScreen()
                    } label: {
                        Label("Open log console", systemImage: "apple.terminal")
                    }
                    NavigationLink {
                        SantanderView()
                    } label: {
                        Label("HouseArrest", systemImage: "house.fill")
                    }
                    NavigationLink {
                        CEView()
                    } label: {
                        Label("CacheExtra Fields", systemImage: "externaldrive.badge.wrench")
                    }
                } header: {
                    Label("Diagnostics", systemImage: "doc.text")
                }

                Section {
                    Picker("Method", selection: $method) {
                        Text("worse_query").tag("worse_query")
                        Text("bad_query").tag("bad_query")
                    }
                    .pickerStyle(.segmented)

                    Button {
                        grant_all(state: state)
                    } label: {
                        Text("Run Exploit")
                    }
                } header: {
                    Label("Exploit", systemImage: "wrench.and.screwdriver")
                }

                Section {
                    TextField("Sandbox Extension Token.", text: $token)
                        .contextMenu {
                            Text("Class: \(token.split(separator: ";").first { $0.contains("com.apple") }.map(String.init) ?? "N/A")")
                            Text("Path: \(token.split(separator: ";").last.map(String.init) ?? "N/A")")

                            Button {
                                UIPasteboard.general.string = token
                            } label: {
                                Label("Copy Token", systemImage: "doc.on.doc")
                            }
                        }
                        .lineLimit(1)

                    Button {
                        token = sandbox_extension_issue_file(path: TweakPaths.gestalt_dir) ?? "Failed to get token."
                    } label: {
                        Text("Generate Token")
                    }
                    .disabled(!state.exploit_succeeded)
                } header: {
                    Label("Token", systemImage: "key")
                } footer: {
                    if !token.isEmpty && token != "Failed to get token." {
                        if valid {
                            Text("Your sandbox token is valid.")
                        } else {
                            Text("Your sandbox token is invalid.")
                        }
                    }

                    if !state.exploit_succeeded {
                        Text("Disabled because the exploit failed. Is your iOS version supported?")
                    }
                }

                Section {
                    PlainToggle(text: "Keep Alive", infoType: .info, infoMessage: "Keeps the app running in the background after you close it, allowing it to remain active.", isOn: $ka_on)
                        .tint(MavikTheme.accent)
                        .onChange(of: ka_on) { _, enabled in
                            if enabled {
                                keep_alive()
                            } else {
                                let_die()
                            }
                        }

                    PlainToggle(text: "Dismiss after importing", infoType: .info, infoMessage: "When enabled, the Tendies explorer will close automatically after importing a .tendies file into PosterBoard.", isOn: $dismiss_after_import)
                        .tint(MavikTheme.accent)

                    PlainToggle(text: "Persist after reboot", infoType: .info, infoMessage: "When enabled, MobileGestalt is written in-place on the same inode, which (hopefully) prevents iOS from regenerating the cache on reboot. Disable to use atomic file replacement instead.", isOn: $atomic_write)
                        .tint(MavikTheme.accent)

                    PlainToggle(text: "Ignore exploit failure", infoType: .info, infoMessage: "When enabled, All Tweaks will be accessible even if the exploit failed.", isOn: $ignore_failure)
                        .tint(MavikTheme.accent)
                } header: {
                    Label("Settings", systemImage: "gear")
                }
            }
            .tint(MavikTheme.accent)
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Text("Done")
                    }
                }
            }
        }
    }
}

/// Wraps mond's own live stdout log view in the MAVIK look.
struct LogsScreen: View {
    var body: some View {
        LogView()
            .padding(16)
            .mavikScreen()
            .navigationTitle("Logs")
            .navigationBarTitleDisplayMode(.inline)
    }
}
