import SwiftUI
import UIKit
import PhotosUI
import UniformTypeIdentifiers

// MARK: - Shared helpers

func logLineColor(_ line: String) -> Color {
    if line.contains("✅") || line.contains("🎉") { return .green }
    if line.contains("❌") { return .red }
    if line.contains("⚠️") { return .orange }
    return .secondary
}

// MARK: - Share Sheet for Exporting .passthm

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Credits

struct CreditRow: View {
    let symbol: String
    let colors: [Color]
    let name: String
    let role: String
    var badge: String? = nil

    var body: some View {
        HStack(spacing: 14) {
            HubTile(symbol: symbol, colors: colors)
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 8) {
                    Text(tk(name)).font(.headline)
                    if let badge = badge {
                        Text(tk(badge))
                            .font(.caption2.bold())
                            .foregroundStyle(Theme.accent)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 2)
                            .background(Capsule().fill(Theme.accent.opacity(0.16)))
                    }
                }
                Text(tk(role))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .hubCard()
    }
}

struct CreditsSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(tk("AirCard-iOS"))
                            .font(.system(size: 30, weight: .heavy, design: .rounded))
                        Text(tk("Apple Wallet Skins & Passcode Themes (iOS 18.0 – 27.2 b2)"))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 4)
                    .padding(.top, 8)

                    CreditRow(symbol: "person.fill", colors: HubColors.blue,
                              name: "@mak5er", role: "Lead & Core Developer", badge: "Chief")
                    CreditRow(symbol: "shippingbox.fill", colors: HubColors.green,
                              name: "@merybist", role: "Base IPA Developer", badge: "Base")
                    CreditRow(symbol: "cpu.fill", colors: HubColors.orange,
                              name: "Core Exploit", role: "airlift (AirTraffic sync sandbox escape)")
                    CreditRow(symbol: "circle.grid.3x3.fill", colors: HubColors.teal,
                              name: "Passcode Themes", role: ".passthm standard (Cowabunga / Nugget)")
                    CreditRow(symbol: "photo.stack.fill", colors: HubColors.green,
                              name: "NeoSpring & PosterBoard",
                              role: "SpringBoard reload & .tendies wallpapers (@neonmodder123, @skadz108, @rooootdev)")
                    CreditRow(symbol: "paintbrush.fill", colors: HubColors.blue,
                              name: "Mtech", role: "Fork, redesign & localization", badge: "Fork")
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 24)
            }
            .airScreen()
            .navigationTitle(tk("Credits"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(tk("Done")) { dismiss() }
                }
            }
        }
    }
}

// MARK: - Pairing File Guide Sheet

struct PairingGuideSheet: View {
    @Environment(\.dismiss) private var dismiss
    var onImportTapped: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    // Header
                    VStack(alignment: .leading, spacing: 6) {
                        Text(tk("Where to find your pairing file"))
                            .font(.title2.bold())
                        Text(tk("AirCard-iOS can import pairing files exported by SideStore, LiveContainer, iLoader, or your computer."))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    // SideStore Card
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "app.badge.checkmark.fill")
                                .font(.title3)
                                .foregroundStyle(Theme.accent)
                            Text(tk("SideStore"))
                                .font(.headline.bold())
                            Spacer()
                            Text(tk("Recommended"))
                                .font(.caption2.bold())
                                .padding(.horizontal, 6).padding(.vertical, 2)
                                .background(Theme.accent.opacity(0.12))
                                .foregroundStyle(Theme.accent)
                                .clipShape(Capsule())
                        }

                        Text(tk("SideStore automatically creates a pairing file during setup. You can pick it directly in the Files app:"))
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(tk("Path in Files app:"))
                                .font(.caption2.bold())
                                .foregroundStyle(.secondary)
                            Text(tk("On My iPhone › SideStore › ALTPairingFile.mobiledevicepairing"))
                                .font(.caption.monospaced())
                                .padding(8)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Theme.bg)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(14)
                    .background(Theme.card)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    // LiveContainer Card
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "shippingbox.fill")
                                .font(.title3)
                                .foregroundStyle(.purple)
                            Text(tk("LiveContainer (SideStore inside)"))
                                .font(.headline.bold())
                        }

                        Text(tk("If you run SideStore inside LiveContainer, the pairing file is stored inside LiveContainer's app storage:"))
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(tk("Path in Files app:"))
                                .font(.caption2.bold())
                                .foregroundStyle(.secondary)
                            Text(tk("On My iPhone › LiveContainer › SideStore › Documents › ALTPairingFile.mobiledevicepairing"))
                                .font(.caption.monospaced())
                                .padding(8)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Theme.bg)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }
                    .padding(14)
                    .background(Theme.card)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    // iLoader / Jitterbug / AltStore Card
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "arrow.down.doc.fill")
                                .font(.title3)
                                .foregroundStyle(.orange)
                            Text(tk("iLoader / Jitterbug / AltStore"))
                                .font(.headline.bold())
                        }

                        Text(tk("• In iLoader: Settings › Export Pairing File › save to Files.\n• In Jitterbug: Export your <UDID>.mobiledevicepairing.\n• On PC/Mac: Run jitterbugpair or export from SideServer / AltServer, then AirDrop to your iPhone."))
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .background(Theme.card)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    // Direct Placement Card
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "folder.fill")
                                .font(.title3)
                                .foregroundStyle(.green)
                            Text(tk("Manual Drop in Files App"))
                                .font(.headline.bold())
                        }

                        Text(tk("You can also copy any .mobiledevicepairing or .plist file directly into:"))
                            .font(.footnote)
                            .foregroundStyle(.secondary)

                        Text(tk("Files app › On My iPhone › AirCard-iOS"))
                            .font(.caption.monospaced())
                            .padding(8)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Theme.bg)
                            .clipShape(RoundedRectangle(cornerRadius: 8))

                        Text(tk("It will immediately appear under 'Discovered in Documents' in AirCard-iOS."))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(14)
                    .background(Theme.card)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    // Action Button
                    Button {
                        dismiss()
                        onImportTapped()
                    } label: {
                        HStack {
                            Spacer()
                            Image(systemName: "square.and.arrow.down.fill")
                            Text(tk("Import Pairing File Now"))
                            Spacer()
                        }
                        .font(.headline)
                        .frame(height: 48)
                    }
                    .buttonStyle(AirPrimaryButtonStyle())
                    .padding(.top, 4)
                }
                .padding()
            }
            .navigationTitle(tk("Pairing Guide"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(tk("Done")) { dismiss() }.bold()
                }
            }
        }
    }
}

// MARK: - Compact Scrollable Log View with 1-Click Copy

struct CompactLogView: View {
    let title: String
    let lines: [String]
    var onClear: (() -> Void)? = nil
    @State private var copied: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                Spacer()
                if let onClear = onClear, !lines.isEmpty {
                    Button(action: onClear) {
                        Image(systemName: "trash")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.borderless)
                    .padding(.trailing, 6)
                }
                Button {
                    UIPasteboard.general.string = lines.joined(separator: "\n")
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    var t = Transaction()
                    t.disablesAnimations = true
                    withTransaction(t) {
                        copied = true
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                        var t2 = Transaction()
                        t2.disablesAnimations = true
                        withTransaction(t2) {
                            copied = false
                        }
                    }
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: copied ? "checkmark" : "doc.on.doc")
                            .font(.system(size: 11, weight: .bold))
                        Text(tk(copied ? "Copied" : "Copy"))
                            .font(.system(size: 11, weight: .bold))
                    }
                    .foregroundStyle(copied ? Color.green : Theme.accent)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(Theme.fill)
                    .clipShape(Capsule())
                }
                .buttonStyle(.borderless)
                .transaction { $0.animation = nil }
            }

            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 2) {
                        ForEach(Array(lines.enumerated()), id: \.offset) { idx, line in
                            Text(line)
                                .font(.system(size: 10, design: .monospaced))
                                .foregroundStyle(logLineColor(line))
                                .textSelection(.enabled)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .id(idx)
                        }
                    }
                    .padding(8)
                }
                .frame(maxHeight: 180)
                .background(Theme.card2)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(Color.secondary.opacity(0.18), lineWidth: 0.5)
                )
                .onChange(of: lines.count) { _, _ in
                    if !lines.isEmpty {
                        proxy.scrollTo(lines.count - 1, anchor: .bottom)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Native Document Picker

struct DocumentPickerView: UIViewControllerRepresentable {
    let allowedContentTypes: [UTType]
    let onPick: (URL) -> Void
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: allowedContentTypes, asCopy: true)
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    final class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: DocumentPickerView

        init(_ parent: DocumentPickerView) {
            self.parent = parent
        }

        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            let shouldStop = url.startAccessingSecurityScopedResource()
            defer {
                if shouldStop { url.stopAccessingSecurityScopedResource() }
            }
            parent.onPick(url)
            parent.dismiss()
        }

        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            parent.dismiss()
        }
    }
}

// MARK: - Root Tab View

struct ContentView: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showThemes: Bool = false
    @State private var showMond: Bool = false
    @AppStorage(ThemeOption.storageKey) private var themeID: String = ThemeOption.defaultID
    @AppStorage(AppLanguage.storageKey) private var lang: String = AppLanguage.systemDefault

    init() { AirAppearance.apply() }

    var body: some View {
        HomeView(showThemes: $showThemes, showMond: $showMond)
            .id(themeID + lang)
        .tint(Theme.accent)
        .preferredColorScheme(.dark)
        .environment(\.locale, Locale(identifier: lang))
        .sheet(isPresented: $showThemes) { ThemePickerSheet() }
.fullScreenCover(isPresented: $showMond) { MondRootView() }
        .alert(tk("Notice"), isPresented: Binding(
            get: { vm.errorMessage != nil },
            set: { if !$0 { vm.errorMessage = nil } }
        )) {
            Button(tk("OK")) { vm.errorMessage = nil }
        } message: {
            Text(vm.errorMessage ?? "")
        }
        .alert(tk("Success! 🎉"), isPresented: $vm.showSuccessAlert) {
            Button(tk("OK")) {}
        } message: {
            Text(vm.successAlertMessage)
        }
        .sheet(isPresented: $vm.showShareSheet) {
            if let url = vm.exportedThemeURL {
                ShareSheet(items: [url])
            }
        }
        .onAppear {
            vm.showSuccessAlert = false
            vm.successAlertMessage = ""
        }
    }
}

// MARK: - Pairing Tab

struct PairingTab: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showDeleteConfirm = false
    @State private var showCredits = false
    @State private var showFilePicker = false
    @State private var showPairingGuide = false

    private var isIOS27OrNewer: Bool {
        ProcessInfo.processInfo.operatingSystemVersion.majorVersion >= 27
    }

    private var isPotentiallyPatchedOS: Bool {
        let os = ProcessInfo.processInfo.operatingSystemVersion
        if os.majorVersion > 27 { return true }
        if os.majorVersion == 27 && os.minorVersion >= 3 { return true }
        return false
    }

    var body: some View {
        Group {
            Form {
                // Header
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(LinearGradient(colors: [Theme.accent, Theme.accentDeep],
                                                         startPoint: .topLeading,
                                                         endPoint: .bottomTrailing))
                                    .frame(width: 40, height: 40)
                                Image(systemName: "creditcard.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(.white)
                            }
                            Text(tk("AirCard-iOS"))
                                .font(.title2.bold())
                            Spacer()
                            Text("iOS \(ProcessInfo.processInfo.operatingSystemVersion.majorVersion) · v1.3.2")
                                .font(.caption.monospaced().bold())
                                .padding(.horizontal, 8).padding(.vertical, 3)
                                .background(Theme.accent.opacity(0.12))
                                .foregroundStyle(Theme.accent)
                                .clipShape(Capsule())
                        }
                        Text(tk("Apply custom wallet card skins and passcode themes on-device. Supports iOS 18.0 – 27.2 beta 2 (iOS 27.2 beta 3+ patched)."))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        if isPotentiallyPatchedOS {
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundStyle(.orange)
                                Text(tk("iOS 27.2 beta 3 or newer detected: Apple patched the AirTraffic exploit on this version. Operations will likely fail."))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.top, 4)
                        }
                    }
                    .padding(.vertical, 4)
                }

                // Network / VPN Status
                Section(tk("Network")) {
                    VPNStatusRow(vm: vm)
                }

                // Pairing Status
                Section(tk("Active Pairing")) {
                    HStack(spacing: 10) {
                        if vm.hasPairingFile {
                            Image(systemName: "checkmark.seal.fill").foregroundStyle(.green)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(tk("Ready to exploit ✅"))
                                    .font(.subheadline.bold())
                                Text("\(vm.pairingFileName) (\(vm.pairingFileSizeString))")
                                    .font(.caption.monospaced())
                                    .foregroundStyle(.secondary)
                            }
                        } else {
                            Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(.orange)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(tk("Not Paired"))
                                    .font(.subheadline.bold())
                                Text(tk(isIOS27OrNewer
                                     ? "Pair on this iPhone below or import a pairing file."
                                     : "Import a pairing file from SideStore, iLoader, or PC below."))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        Spacer()
                        if vm.hasPairingFile {
                            Button(role: .destructive) {
                                showDeleteConfirm = true
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundStyle(.red)
                            }
                            .buttonStyle(.borderless)
                        }
                    }

                    if vm.hasPairingFile {
                        Button(role: .destructive) {
                            showDeleteConfirm = true
                        } label: {
                            HStack {
                                Spacer()
                                Image(systemName: "trash.fill")
                                Text(tk("Delete Pairing File"))
                                Spacer()
                            }
                            .font(.subheadline.bold())
                            .foregroundStyle(.red)
                        }
                    }
                }
                .confirmationDialog(tk("Delete pairing session?"),
                    isPresented: $showDeleteConfirm,
                    titleVisibility: .visible
                ) {
                    Button(tk("Delete Pairing"), role: .destructive) { vm.deletePairingFile() }
                    Button(tk("Cancel"), role: .cancel) {}
                } message: {
                    Text(tk("The active pairing credentials will be removed so you can re-pair or import another file."))
                }

                // Pairing File Import (SideStore / iLoader / PC)
                Section(tk("Pairing File")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Button {
                            showFilePicker = true
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "square.and.arrow.down.fill")
                                    .foregroundStyle(Theme.accent)
                                Text(tk("Import Pairing File…"))
                                    .font(.headline)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 4)
                        }

                        Button {
                            showPairingGuide = true
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "questionmark.circle")
                                Text(tk("Where to find SideStore / LiveContainer pairing file?"))
                            }
                            .font(.footnote)
                            .foregroundStyle(Theme.accent)
                        }
                        .buttonStyle(.plain)

                        Text(tk("Supports .mobiledevicepairing, .plist, or .mobilepair exported from SideStore, iLoader, AltStore, Jitterbug, or Mac/PC."))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if !vm.documentsPlistFiles.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(tk("Discovered in Documents:"))
                                .font(.caption.bold())
                                .foregroundStyle(.secondary)

                            ForEach(vm.documentsPlistFiles, id: \.self) { filename in
                                HStack {
                                    Image(systemName: "doc.text.fill")
                                        .foregroundStyle(Theme.accent)
                                    Text(filename)
                                        .font(.caption.monospaced())
                                        .lineLimit(1)
                                        .truncationMode(.middle)
                                    Spacer()
                                    Button(tk("Use")) {
                                        vm.selectPairingFile(filename: filename)
                                    }
                                    .buttonStyle(AirSecondaryButtonStyle())
                                    .controlSize(.small)
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                // On-Device Pairing Section (shown ONLY on iOS 27+)
                if isIOS27OrNewer {
                    Section(tk("Pair on This iPhone")) {
                        if vm.pairingPhase == .pairing {
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(spacing: 8) {
                                    ProgressView().scaleEffect(0.85)
                                    Text(vm.pairingStatus.isEmpty ? L("Starting local pairing host…") : vm.pairingStatus)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }

                                if let pin = vm.pairingPIN {
                                    VStack(alignment: .leading, spacing: 12) {
                                        Text(tk("ENTER THIS PIN ON THIS IPHONE:"))
                                            .font(.caption2.bold().uppercaseSmallCaps())
                                            .foregroundStyle(.secondary)

                                        HStack(alignment: .center, spacing: 0) {
                                            Text(pin)
                                                .font(.system(size: 40, weight: .black, design: .monospaced))
                                                .foregroundStyle(.orange)
                                            Spacer()
                                            Button {
                                                UIPasteboard.general.string = pin
                                                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                                            } label: {
                                                Label(tk("Copy"), systemImage: "doc.on.doc")
                                                    .font(.caption.bold())
                                            }
                                            .buttonStyle(AirSecondaryButtonStyle())
                                            .tint(.orange)
                                        }

                                        Text(tk("Settings › Privacy & Security › Developer Mode › Pair with AirCard-iOS"))
                                            .font(.footnote.weight(.semibold))
                                            .foregroundStyle(.primary)

                                        Button {
                                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                                UIApplication.shared.open(url)
                                            }
                                        } label: {
                                            Label(tk("Open Settings App Now"), systemImage: "arrow.up.forward.app")
                                                .bold()
                                                .frame(maxWidth: .infinity, alignment: .center)
                                        }
                                        .buttonStyle(AirPrimaryButtonStyle())
                                        .tint(.orange)
                                    }
                                    .padding(14)
                                    .background(Color.orange.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                }

                                Button(role: .cancel) {
                                    vm.cancelPairing()
                                } label: {
                                    HStack(spacing: 8) {
                                        Spacer()
                                        Image(systemName: "xmark")
                                        Text(tk("Cancel Pairing"))
                                        Spacer()
                                    }
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 44)
                                }
                                .buttonStyle(AirSecondaryButtonStyle())
                                .tint(.red)
                            }
                        } else {
                            VStack(spacing: 12) {
                                if !vm.pairingStatus.isEmpty && vm.pairingStatus != "idle" {
                                    Text(vm.pairingStatus)
                                        .font(.subheadline.weight(.medium))
                                        .foregroundStyle(
                                            vm.pairingStatus.contains("✅") ? .green :
                                            vm.pairingStatus.contains("❌") || vm.pairingStatus.contains("failed") ? .red :
                                            .secondary
                                        )
                                        .multilineTextAlignment(.center)
                                        .frame(maxWidth: .infinity, alignment: .center)
                                }

                                Button {
                                    vm.startPairing()
                                } label: {
                                    HStack(spacing: 8) {
                                        Spacer()
                                        Image(systemName: "antenna.radiowaves.left.and.right")
                                            .font(.body.weight(.semibold))
                                        Text(tk(vm.hasPairingFile ? "Re-Pair This iPhone" : "Pair This iPhone"))
                                            .font(.headline)
                                        Spacer()
                                    }
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                }
                                .buttonStyle(AirPrimaryButtonStyle())
                            }
                            .listRowInsets(EdgeInsets(top: 12, leading: 14, bottom: 12, trailing: 14))
                        }
                    }
                }

                if !vm.log.isEmpty {
                    Section {
                        CompactLogView(
                            title: LF("Activity Log (%lld lines)", vm.log.count),
                            lines: vm.log,
                            onClear: { vm.log.removeAll() }
                        )
                    }
                }
            }
            .airScreen()
            .navigationTitle(tk("AirCard-iOS"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showCredits = true
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "heart.fill")
                                .font(.caption)
                            Text(tk("Credits"))
                                .font(.caption.bold())
                        }
                        .foregroundStyle(.pink)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.pink.opacity(0.12))
                        .clipShape(Capsule())
                    }
                }
            }
            .sheet(isPresented: $showCredits) {
                CreditsSheet()
            }
            .sheet(isPresented: $showFilePicker) {
                DocumentPickerView(allowedContentTypes: [
                    UTType(filenameExtension: "mobiledevicepairing") ?? .data,
                    UTType(filenameExtension: "plist") ?? .propertyList,
                    UTType(filenameExtension: "mobilepair") ?? .data,
                    .propertyList,
                    .data,
                    .item
                ]) { url in
                    _ = vm.importPairingFile(from: url, originalName: url.lastPathComponent)
                }
            }
            .sheet(isPresented: $showPairingGuide) {
                PairingGuideSheet {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        showFilePicker = true
                    }
                }
            }
            .onAppear {
                vm.refreshNetworkStatus()
                vm.refreshPairingFile()
            }
            .refreshable {
                vm.refreshNetworkStatus()
                vm.refreshPairingFile()
            }
        }
    }
}

// MARK: - VPN Status Row

struct VPNStatusRow: View {
    @ObservedObject var vm: AppViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                Image(systemName: vm.vpnUp
                      ? "checkmark.shield.fill"
                      : "exclamationmark.triangle.fill")
                    .font(.title3)
                    .foregroundStyle(vm.vpnUp ? .green : .orange)
                VStack(alignment: .leading, spacing: 2) {
                    Text(tk(vm.vpnUp ? "Loopback VPN Active" : "Loopback VPN Not Detected"))
                        .font(.subheadline.bold())
                    Text(tk(vm.vpnUp
                         ? "RSD tunnel ready — exploit will connect."
                         : "Connect LocalDevVPN before running flashes."))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            if !vm.vpnUp {
                VStack(alignment: .leading, spacing: 6) {
                    Text(tk("Setup LocalDevVPN:"))
                        .font(.caption.bold())
                    ForEach([
                        "1. Open LocalDevVPN app and tap Connect.",
                        "2. Return to AirCard-iOS — status indicator turns green."
                    ], id: \.self) { step in
                        Text(tk(step))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Link(tk("Launch LocalDevVPN"),
                         destination: URL(string: "localdevvpn://")!)
                        .font(.caption.bold())
                }
                .padding(10)
                .background(Color.orange.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            }

            HStack(spacing: 8) {
                Text(tk("Device IP:"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                TextField(tk("10.7.0.1"), text: $vm.deviceIP)
                    .font(.caption.monospaced())
                    .keyboardType(.decimalPad)
                    .autocorrectionDisabled()
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Theme.fill)
                    .clipShape(RoundedRectangle(cornerRadius: 6))
                    .frame(width: 120)
                Spacer()
                Button {
                    vm.refreshNetworkStatus()
                } label: {
                    Image(systemName: "arrow.clockwise")
                        .font(.caption.bold())
                }
                .buttonStyle(AirSecondaryButtonStyle())
                .controlSize(.mini)
            }

            if !vm.networkDetail.isEmpty {
                Text(vm.networkDetail)
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(.tertiary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Apple Wallet Card View Component (Authentic AirCard Style)

struct WalletCardView: View {
    let card: CardItem
    let cardIndex: Int
    let onToggleSelected: (Bool) -> Void
    let onPickImage: () -> Void
    let onClearImage: () -> Void
    let onDelete: () -> Void
    var onRename: ((String) -> Void)? = nil

    @State private var copied = false
    @State private var isRenaming = false
    @State private var renameText = ""

    var body: some View {
        VStack(spacing: 12) {
            // Realistic Apple Wallet Card Mockup (1.586 : 1 aspect ratio)
            GeometryReader { geo in
                let width = geo.size.width
                let height = width / 1.586

                ZStack {
                    if let img = card.uiImage {
                        // Custom skin applied
                        ZStack(alignment: .topTrailing) {
                            Image(uiImage: img)
                                .resizable()
                                .scaledToFill()
                                .frame(width: width, height: height)
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                            // Subtle Apple Wallet Card Gloss Overlay
                            LinearGradient(
                                colors: [.white.opacity(0.18), .clear, .black.opacity(0.12)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                            // Top Right Remove Button
                            Button(action: onClearImage) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 24))
                                    .foregroundStyle(.white.opacity(0.95))
                                    .background(Circle().fill(Color.black.opacity(0.55)))
                            }
                            .buttonStyle(.plain)
                            .padding(10)
                        }
                    } else {
                        // Empty / Placeholder Card Mockup
                        ZStack {
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Theme.card,
                                            Theme.card2
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )

                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(
                                    Color.secondary.opacity(0.25),
                                    style: StrokeStyle(lineWidth: 1.5, dash: [6, 4])
                                )

                            // Contactless & Chip icons
                            VStack(alignment: .leading) {
                                HStack {
                                    Image(systemName: "wave.3.right")
                                        .font(.system(size: 15))
                                        .foregroundStyle(.secondary.opacity(0.6))
                                    Spacer()
                                    Image(systemName: "creditcard")
                                        .font(.system(size: 16))
                                        .foregroundStyle(.secondary.opacity(0.5))
                                }
                                .padding(14)
                                Spacer()
                            }

                            // Center Action Callout
                            VStack(spacing: 8) {
                                Image(systemName: "photo.badge.plus")
                                    .font(.system(size: 32))
                                    .foregroundStyle(Theme.accent)

                                Text(tk("Assign Card Skin"))
                                    .font(.subheadline.bold())
                                    .foregroundStyle(.primary)

                                Text(tk("Tap to choose photo"))
                                    .font(.caption2)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .frame(width: width, height: height)
                .shadow(color: .black.opacity(0.12), radius: 6, y: 3)
                .contentShape(Rectangle())
                .onTapGesture { onPickImage() }
            }
            .aspectRatio(1.586, contentMode: .fit)

            // Card Controls & Meta Bar
            HStack(spacing: 8) {
                Toggle(tk(""), isOn: Binding(
                    get: { card.isSelected },
                    set: { onToggleSelected($0) }
                ))
                .labelsHidden()

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 6) {
                        Text(card.title)
                            .font(.system(size: 13, weight: .bold))
                            .lineLimit(1)

                        if let network = card.paymentNetwork {
                            Text(network)
                                .font(.system(size: 9, weight: .bold))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Theme.accent.opacity(0.12))
                                .foregroundStyle(Theme.accent)
                                .clipShape(Capsule())
                        }
                    }

                    // Monospace Hash Pill with Copy Button
                    HStack(spacing: 4) {
                        Text(card.id.prefix(8) + "…" + card.id.suffix(6))
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundStyle(.secondary)

                        Button {
                            UIPasteboard.general.string = card.id
                            UIImpactFeedbackGenerator(style: .light).impactOccurred()
                            copied = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
                        } label: {
                            Image(systemName: copied ? "checkmark.circle.fill" : "doc.on.doc")
                                .font(.system(size: 10))
                                .foregroundStyle(copied ? .green : .secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }

                Spacer()

                Button {
                    renameText = card.displayName ?? ""
                    isRenaming = true
                } label: {
                    Image(systemName: "pencil")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                        .frame(width: 28, height: 28)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                if card.uiImage != nil {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.system(size: 14))
                }

                Button(role: .destructive, action: onDelete) {
                    Image(systemName: "trash")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                        .frame(width: 32, height: 32)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 4)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Theme.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(card.isSelected ? Theme.accent.opacity(0.35) : Color.clear, lineWidth: 1.5)
        )
        .alert(tk("Rename Card"), isPresented: $isRenaming) {
            TextField(tk("Card Name (e.g. Monobank)"), text: $renameText)
            Button(tk("Save")) {
                onRename?(renameText)
            }
            Button(tk("Cancel"), role: .cancel) {}
        } message: {
            Text(tk("Enter a custom display name or bank name for this card."))
        }
    }
}

// MARK: - Wallet Cards Tab

struct WalletCardsTab: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var newHashText = ""
    @State private var showAddSheet = false
    enum ActiveCardPicker: Identifiable {
        case singleCard(String)
        case bulkAll
        var id: String {
            switch self {
            case .singleCard(let id): return id
            case .bulkAll: return "bulk_all"
            }
        }
    }
    @State private var activePicker: ActiveCardPicker? = nil
    @State private var showSourceDialog: Bool = false
    @State private var isPhotosPickerPresented: Bool = false
    @State private var isDocumentPickerPresented: Bool = false
    @State private var showCredits = false
    private struct CropRequest: Identifiable {
        let id = UUID()
        let image: UIImage
        let target: ActiveCardPicker
    }
    @State private var pendingCrop: CropRequest?
    @State private var cropRequest: CropRequest?
    @State private var photoLoadFailed = false
    @State private var pendingLoadError = false
    @State private var cropAccepted = false

    var body: some View {
        Group {
            ScrollView {
                VStack(spacing: 16) {
                    scannerBanner

                    if vm.cards.isEmpty {
                        walletEmptyState
                            .padding(.top, 40)
                    } else {
                        cardsList
                    }
                }
                .padding(.vertical)
                .transaction { $0.animation = nil }
            }
            .transaction { $0.animation = nil }
            .background(AirBackground())
            .airScreen()
            .navigationTitle(LF("Wallet Cards (%lld)", vm.cards.count))
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        vm.toggleCardScanning()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: vm.isScanningCards ? "stop.circle.fill" : "wave.3.left.circle")
                            Text(tk(vm.isScanningCards ? "Stop Scan" : "Scan Cards"))
                        }
                        .font(.subheadline.bold())
                        .foregroundStyle(vm.isScanningCards ? .red : Theme.accent)
                    }
                    .transaction { $0.animation = nil }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Menu {
                        Button {
                            showAddSheet = true
                        } label: {
                            Label(tk("Add Card Manually"), systemImage: "plus")
                        }
                        if !vm.cards.isEmpty {
                            Button {
                                activePicker = .bulkAll
                                showSourceDialog = true
                            } label: {
                                Label(tk("Set Skin for All Cards..."), systemImage: "photo.on.rectangle.angled")
                            }

                            Divider()

                            Button {
                                vm.selectAllCards(true)
                            } label: {
                                Label(tk("Select All"), systemImage: "checkmark.circle")
                            }

                            Button {
                                vm.selectAllCards(false)
                            } label: {
                                Label(tk("Deselect All"), systemImage: "circle")
                            }

                            Divider()

                            Button(role: .destructive) {
                                withAnimation(.spring(response: 0.32, dampingFraction: 0.82)) {
                                    vm.clearAllCards()
                                }
                            } label: {
                                Label(tk("Clear All Cards"), systemImage: "trash")
                            }

                            Divider()

                            Button {
                                showCredits = true
                            } label: {
                                Label(tk("Credits"), systemImage: "heart.fill")
                            }
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title3)
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    flashButton
                }
            }
            .sheet(isPresented: $showCredits) {
                CreditsSheet()
            }
            .sheet(isPresented: $showAddSheet) {
                AddCardSheet(hashText: $newHashText) {
                    vm.addCardHash(newHashText)
                    newHashText = ""
                    showAddSheet = false
                }
            }
            .confirmationDialog(tk("Choose Image Source"), isPresented: $showSourceDialog, titleVisibility: .visible) {
                Button {
                    isPhotosPickerPresented = true
                } label: {
                    Label(tk("Photo Library"), systemImage: "photo.on.rectangle")
                }
                Button {
                    isDocumentPickerPresented = true
                } label: {
                    Label(tk("Choose from Files…"), systemImage: "folder")
                }
                Button(tk("Cancel"), role: .cancel) {
                    activePicker = nil
                }
            }
            .sheet(isPresented: $isPhotosPickerPresented, onDismiss: { activePicker = nil }) {
                if let target = activePicker {
                    CardPhotoPicker { image in
                        assignImage(image, to: target)
                    }
                }
            }
            .sheet(isPresented: $isDocumentPickerPresented, onDismiss: presentPendingCrop) {
                DocumentPickerView(allowedContentTypes: [
                    .image, .png, .jpeg, .heic,
                    UTType(filenameExtension: "webp") ?? .image,
                    UTType(filenameExtension: "tiff") ?? .image
                ]) { url in
                    guard let picker = activePicker else { return }
                    if let data = try? Data(contentsOf: url),
                       let image = ImageEngine.safeImageFromData(data, maxDimension: 2560) {
                        pendingCrop = CropRequest(image: image, target: picker)
                    } else {
                        pendingLoadError = true
                    }
                    activePicker = nil
                }
            }
            .sheet(item: $cropRequest, onDismiss: {
                if !cropAccepted { isDocumentPickerPresented = true }
            }) { request in
                CardPhotoCropView(image: request.image) { croppedImage in
                    cropAccepted = true
                    assignImage(croppedImage, to: request.target)
                    activePicker = nil
                }
            }
            .alert(tk("Couldn't Load Photo"), isPresented: $photoLoadFailed) {
                Button(tk("OK"), role: .cancel) { }
            } message: {
                Text(tk("Choose another image or try downloading the photo to your iPhone first."))
            }
        }
    }

    private func assignImage(_ image: UIImage, to target: ActiveCardPicker) {
        switch target {
        case .singleCard(let cardId):
            vm.setCardImage(for: cardId, image: image)
        case .bulkAll:
            vm.setSkinForAllCards(image: image)
        }
    }

    private func presentPendingCrop() {
        guard !isPhotosPickerPresented, !isDocumentPickerPresented else { return }
        if let request = pendingCrop {
            pendingCrop = nil
            cropAccepted = false
            activePicker = request.target
            cropRequest = request
        } else if pendingLoadError {
            pendingLoadError = false
            photoLoadFailed = true
        }
    }

    @ViewBuilder
    private var scannerBanner: some View {
        if vm.isScanningCards || !vm.scanStatusText.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    if vm.isScanningCards {
                        ProgressView().scaleEffect(0.85)
                        Text(tk("Live Scanner Active"))
                            .font(.subheadline.bold())
                            .foregroundStyle(Theme.accent)
                    } else {
                        Image(systemName: "wave.3.left.circle")
                            .foregroundStyle(.secondary)
                        Text(tk("Scanner Status"))
                            .font(.subheadline.bold())
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    if vm.isScanningCards {
                        Button(tk("Stop")) {
                            vm.stopCardScanning()
                        }
                        .font(.caption.bold())
                        .buttonStyle(AirPrimaryButtonStyle())
                        .tint(.red)
                        .controlSize(.small)
                    }
                }
                Text(vm.scanStatusText)
                    .font(.caption)
                    .foregroundStyle(vm.scanStatusText.contains("stopped") || vm.scanStatusText.contains("error") ? .orange : .secondary)
            }
            .padding(14)
            .background(vm.isScanningCards ? Theme.accent.opacity(0.12) : Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal)
            .transaction { $0.animation = nil }
        }
    }

    @ViewBuilder
    private var cardsList: some View {
        VStack(spacing: 16) {
            ForEach(vm.cards, id: \.id) { card in
                let cardIndex = vm.cards.firstIndex(where: { $0.id == card.id }) ?? 0
                WalletCardView(
                    card: card,
                    cardIndex: cardIndex,
                    onToggleSelected: { isSelected in
                        vm.setCardSelected(id: card.id, selected: isSelected)
                    },
                    onPickImage: {
                        activePicker = .singleCard(card.id)
                        showSourceDialog = true
                    },
                    onClearImage: { vm.clearCardImage(for: card.id) },
                    onDelete: {
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        vm.deleteCard(id: card.id)
                    },
                    onRename: { newName in
                        vm.updateCardName(id: card.id, newName: newName)
                    }
                )
                .id(card.id)
                .transition(.asymmetric(
                    insertion: .scale(scale: 0.95).combined(with: .opacity),
                    removal: .scale(scale: 0.85).combined(with: .opacity)
                ))
            }

            if !vm.cardFlashLog.isEmpty {
                CompactLogView(
                    title: LF("Flash Log (%lld lines)", vm.cardFlashLog.count),
                    lines: vm.cardFlashLog,
                    onClear: { vm.cardFlashLog.removeAll() }
                )
                .padding(.top, 8)
            }
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private var flashButton: some View {
        Button {
            vm.flashCards()
        } label: {
            HStack(spacing: 6) {
                if case .running = vm.cardFlashPhase {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .scaleEffect(0.75)
                    Text(tk("Flashing…"))
                        .font(.system(size: 13, weight: .semibold))
                } else if case .done(let ok) = vm.cardFlashPhase, !ok {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 12, weight: .semibold))
                    Text(tk("Retry"))
                        .font(.system(size: 13, weight: .semibold))
                } else {
                    Image(systemName: "bolt.fill")
                        .font(.system(size: 12, weight: .semibold))
                    Text(tk("Flash"))
                        .font(.system(size: 13, weight: .semibold))
                }
            }
            .padding(.horizontal, 4)
            .frame(minHeight: 28)
        }
        .buttonStyle(AirPrimaryButtonStyle())
        .tint({
            if case .done(let ok) = vm.cardFlashPhase, !ok {
                return Color.orange
            }
            return Theme.accent
        }())
        .disabled(!vm.canFlashCards || vm.cardFlashPhase == .running)
        .animation(.easeInOut(duration: 0.2), value: vm.cardFlashPhase)
    }

    private var walletEmptyState: some View {
        VStack(spacing: 18) {
            Image(systemName: "creditcard.viewfinder")
                .font(.system(size: 56))
                .foregroundStyle(Theme.accent.opacity(0.8))

            Text(tk("No Cards Detected Yet"))
                .font(.title3.bold())

            VStack(alignment: .leading, spacing: 10) {
                HStack(alignment: .top, spacing: 10) {
                    Text(tk("1."))
                        .bold()
                        .foregroundStyle(Theme.accent)
                    Text(tk("Tap **Scan Cards** in the toolbar above."))
                }
                HStack(alignment: .top, spacing: 10) {
                    Text(tk("2."))
                        .bold()
                        .foregroundStyle(Theme.accent)
                    Text(tk("On this iPhone, **double-click the Side button** (Apple Pay), authenticate with **Face ID**, and **tap your card**."))
                }
                HStack(alignment: .top, spacing: 10) {
                    Text(tk("3."))
                        .bold()
                        .foregroundStyle(Theme.accent)
                    Text(tk("Your card will appear here automatically!"))
                }
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .padding(16)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal, 24)

            HStack(spacing: 12) {
                Button {
                    vm.toggleCardScanning()
                } label: {
                    HStack(spacing: 6) {
                        Spacer()
                        Image(systemName: vm.isScanningCards ? "stop.circle.fill" : "wave.3.left.circle")
                        Text(tk(vm.isScanningCards ? "Stop Scan" : "Scan Cards"))
                        Spacer()
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                }
                .buttonStyle(AirPrimaryButtonStyle())
                .tint(vm.isScanningCards ? .red : Theme.accent)
                .transaction { $0.animation = nil }

                Button {
                    showAddSheet = true
                } label: {
                    HStack(spacing: 6) {
                        Spacer()
                        Image(systemName: "plus")
                        Text(tk("Add Manually"))
                        Spacer()
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                }
                .buttonStyle(AirSecondaryButtonStyle())
                .transaction { $0.animation = nil }
            }
            .padding(.horizontal, 24)
            .transaction { $0.animation = nil }
        }
        .frame(maxWidth: .infinity)
        .transaction { $0.animation = nil }
    }
}

// MARK: - Add Card Sheet

struct AddCardSheet: View {
    @Binding var hashText: String
    let onAdd: () -> Void
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section(tk("Card Hash")) {
                    TextField(tk("Paste card hash (e.g. M6nDwZrkYbFl…)"), text: $hashText, axis: .vertical)
                        .font(.system(.body, design: .monospaced))
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .lineLimit(4...8)
                }
                Section {
                    Text(tk("You can add multiple hashes at once — separate them with spaces, commas, or newlines."))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .airScreen()
            .navigationTitle(tk("Add Card"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(tk("Cancel")) { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(tk("Add")) { onAdd() }
                        .disabled(hashText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .bold()
                }
            }
        }
    }
}

// MARK: - Passcode Theme Tab

struct PasscodeThemeTab: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showCredits = false

    var body: some View {
        Group {
            Form {
                // Mode picker
                Section {
                    Picker(tk("Mode"), selection: $vm.passcodeMode) {
                        ForEach(CreatorMode.allCases) { mode in
                            Text(tk(mode.rawValue)).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                if vm.passcodeMode == .applyTheme {
                    ApplyThemeSection()
                } else {
                    ThemeCreatorSection()
                }

                // Flash log
                if !vm.passthmFlashLog.isEmpty {
                    Section {
                        CompactLogView(
                            title: LF("Flash Log (%lld lines)", vm.passthmFlashLog.count),
                            lines: vm.passthmFlashLog,
                            onClear: { vm.passthmFlashLog.removeAll() }
                        )
                    }
                }
            }
            .airScreen()
            .navigationTitle(tk("Passcode Theme"))
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showCredits = true
                    } label: {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.pink)
                    }
                }
            }
            .sheet(isPresented: $showCredits) {
                CreditsSheet()
            }
            .onAppear { vm.scanDocumentsDirectory() }
        }
    }
}

// MARK: Apply Theme section

struct ApplyThemeSection: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var showDocumentPicker = false

    var body: some View {
        // Themes dropped directly into Documents folder
        if !vm.documentsThemes.isEmpty {
            Section(tk("Themes in App Folder (On My iPhone › AirCard-iOS)")) {
                ForEach(vm.documentsThemes, id: \.self) { file in
                    HStack {
                        Image(systemName: "paintpalette.fill")
                            .foregroundStyle(.pink)
                        Text(file)
                            .font(.system(size: 13, design: .monospaced))
                        Spacer()
                        Button(tk("Load")) {
                            vm.loadPassthmFromDocuments(filename: file)
                        }
                        .font(.caption.bold())
                        .buttonStyle(AirPrimaryButtonStyle())
                        .controlSize(.small)
                    }
                }
            }
        }

        Section(tk("Browse Files")) {
            HStack {
                Button {
                    showDocumentPicker = true
                } label: {
                    Label(vm.loadedTheme == nil ? "Choose .passthm from Files…" : "Change .passthm…",
                          systemImage: "doc.badge.plus")
                        .frame(maxWidth: .infinity, alignment: .center)
                }

                if vm.loadedTheme != nil {
                    Button {
                        vm.clearLoadedTheme()
                    } label: {
                        Text(tk("Clear"))
                            .font(.caption.bold())
                            .foregroundStyle(.red)
                    }
                    .buttonStyle(.borderless)
                }
            }
            .sheet(isPresented: $showDocumentPicker) {
                DocumentPickerView(allowedContentTypes: [
                    UTType(filenameExtension: "passthm") ?? .archive,
                    UTType.zip,
                    UTType.archive
                ]) { url in
                    vm.loadPassthm(url: url)
                }
            }
        }

        if let theme = vm.loadedTheme {
            Section(tk("Interactive Lock Screen Preview")) {
                KeypadPreviewView(keys: theme.keysPreview)
                    .listRowInsets(EdgeInsets(top: 6, leading: 6, bottom: 6, trailing: 6))
                    .listRowBackground(Color.clear)
            }

            Section(tk("Theme Information")) {
                LabeledContent(tk("Files in theme"), value: "\(theme.fileCount)")
                LabeledContent(tk("Digits styled"), value: "\(theme.keysPreview.count) keys")

                Button {
                    vm.adoptThemeIntoCreator()
                } label: {
                    Label(tk("Edit in Theme Creator"), systemImage: "pencil")
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .buttonStyle(AirSecondaryButtonStyle())
            }

            PasscodeTargetSection()

            Section {
                VStack(spacing: 12) {
                    flashButton

                    Button(role: .destructive) {
                        vm.clearLoadedTheme()
                    } label: {
                        HStack(spacing: 8) {
                            Spacer()
                            Image(systemName: "trash")
                            Text(tk("Remove / Unload Theme"))
                            Spacer()
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                    }
                    .buttonStyle(AirSecondaryButtonStyle())
                    .tint(.red)
                }
                .listRowInsets(EdgeInsets(top: 12, leading: 14, bottom: 12, trailing: 14))
            }
        }
    }

    @ViewBuilder
    private var flashButton: some View {
        if case .running = vm.passthmFlashPhase {
            HStack(spacing: 10) {
                ProgressView()
                VStack(alignment: .leading, spacing: 4) {
                    Text(tk("Flashing Theme…")).font(.subheadline.bold())
                    ProgressView(value: vm.passthmFlashProgress)
                }
            }
            .padding(.vertical, 4)
        } else if case .done(let ok) = vm.passthmFlashPhase, !ok {
            Button {
                vm.flashPassthm()
            } label: {
                HStack(spacing: 8) {
                    Spacer()
                    Image(systemName: "arrow.clockwise")
                    Text(tk("Retry Flash Theme"))
                    Spacer()
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            }
            .buttonStyle(AirPrimaryButtonStyle())
            .tint(.orange)
            .disabled(!vm.canFlashPassthm)
        } else {
            Button {
                vm.flashPassthm()
            } label: {
                HStack(spacing: 8) {
                    Spacer()
                    Image(systemName: "bolt.fill")
                    Text(tk("Flash Theme to iPhone"))
                    Spacer()
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            }
            .buttonStyle(AirPrimaryButtonStyle())
            .disabled(!vm.canFlashPassthm)
        }
    }
}

// MARK: - Passcode Target Section (matching AirCard macOS)

struct PasscodeTargetSection: View {
    @EnvironmentObject var vm: AppViewModel

    var body: some View {
        Section {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    Image(systemName: "bolt.badge.clock")
                        .foregroundColor(Theme.accent)
                        .font(.headline)
                    Text(tk("Flash & Language Target"))
                        .font(.headline)
                }

                // 1. Target System
                VStack(alignment: .leading, spacing: 4) {
                    Text(tk("System Caches"))
                        .font(.caption.bold())
                        .foregroundColor(.secondary)
                    Picker(tk("System Caches"), selection: $vm.targetTelephonyVersion) {
                        Text(tk("TelephonyUI-10 (iOS 18+)")).tag("TelephonyUI-10")
                        Text(tk("TelephonyUI-9 (iOS 16–17)")).tag("TelephonyUI-9")
                        Text(tk("TelephonyUI-8 (iOS 14–15)")).tag("TelephonyUI-8")
                        Text(tk("Universal (All)")).tag("all")
                    }
                    .pickerStyle(.menu)
                    .labelsHidden()
                }

                Divider()

                // 2. System Language
                VStack(alignment: .leading, spacing: 4) {
                    Text(tk("System Language"))
                        .font(.caption.bold())
                        .foregroundColor(.secondary)
                    Picker(tk("System Language"), selection: $vm.passcodeLanguageTarget) {
                        ForEach(PasscodeLanguageTarget.allCases) { item in
                            Text(tk(item.rawValue)).tag(item)
                        }
                    }
                    .pickerStyle(.menu)
                    .labelsHidden()
                }

                Divider()

                // 3. Font Weight / Style
                VStack(alignment: .leading, spacing: 4) {
                    Text(tk("Font Weight / Style"))
                        .font(.caption.bold())
                        .foregroundColor(.secondary)
                    Picker(tk("Font Weight / Style"), selection: $vm.passcodeBoldTarget) {
                        ForEach(PasscodeBoldTarget.allCases) { item in
                            Text(tk(item.rawValue)).tag(item)
                        }
                    }
                    .pickerStyle(.menu)
                    .labelsHidden()
                }

                // Dynamic hint
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: vm.passcodeLanguageTarget == .all && vm.passcodeBoldTarget == .both ? "globe" : "bolt.fill")
                        .font(.caption)
                        .foregroundColor(vm.passcodeLanguageTarget == .all && vm.passcodeBoldTarget == .both ? .secondary : .orange)
                        .padding(.top, 1)

                    if vm.passcodeLanguageTarget == .all && vm.passcodeBoldTarget == .both {
                        Text(tk("Universal mode flashes ~600 files for all languages & Bold text. Selecting a specific language (e.g. Ukrainian) speeds up flashing dramatically."))
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    } else {
                        Text(LF("Fast mode selected: only targets %@ with %@.", L(vm.passcodeLanguageTarget.rawValue), L(vm.passcodeBoldTarget.rawValue)))
                            .font(.caption2)
                            .foregroundColor(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(.vertical, 4)
        }
    }
}

// MARK: Theme Creator section

struct ThemeCreatorSection: View {
    @EnvironmentObject var vm: AppViewModel
    @State private var selectedDigitForPicker: String? = nil
    @State private var showKeySourceDialog: Bool = false
    @State private var isKeyPhotosPickerPresented: Bool = false
    @State private var isKeyDocumentPickerPresented: Bool = false
    @State private var selectedKey: [PhotosPickerItem] = []

    @State private var showPosterSourceDialog: Bool = false
    @State private var isPosterPhotosPickerPresented: Bool = false
    @State private var isPosterDocumentPickerPresented: Bool = false
    @State private var selectedPoster: [PhotosPickerItem] = []

    var body: some View {
        Section(tk("Slice Mode")) {
            Picker(tk(""), selection: $vm.sliceMode) {
                ForEach(SliceMode.allCases) { m in
                    Text(tk(m.rawValue)).tag(m)
                }
            }
            .pickerStyle(.segmented)
        }

        if vm.sliceMode == .posterSlice {
            posterSliceSection
        } else {
            individualKeysSection
        }

        // Preview
        Section(tk("Interactive Lock Screen Preview")) {
            KeypadPreviewView(keys: vm.effectiveKeys)
                .listRowInsets(EdgeInsets(top: 6, leading: 6, bottom: 6, trailing: 6))
                .listRowBackground(Color.clear)
        }

        PasscodeTargetSection()

        // Action Section
        Section {
            VStack(spacing: 12) {
                flashButton

                if !vm.effectiveKeys.isEmpty {
                    Button {
                        _ = vm.exportPassthm()
                    } label: {
                        HStack(spacing: 8) {
                            Spacer()
                            Image(systemName: "square.and.arrow.up")
                            Text(tk("Export .passthm..."))
                            Spacer()
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                    }
                    .buttonStyle(AirSecondaryButtonStyle())

                    Button(role: .destructive) {
                        vm.clearAllCreator()
                    } label: {
                        HStack(spacing: 8) {
                            Spacer()
                            Image(systemName: "trash")
                            Text(tk("Clear All"))
                            Spacer()
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                    }
                    .buttonStyle(AirSecondaryButtonStyle())
                    .tint(.red)
                }
            }
            .listRowInsets(EdgeInsets(top: 12, leading: 14, bottom: 12, trailing: 14))
        }
    }

    private var posterSliceSection: some View {
        Group {
            Section(tk("Poster Image")) {
                Button {
                    showPosterSourceDialog = true
                } label: {
                    Label(vm.posterImage == nil ? "Select Photo for Keypad…" : "Change Photo…",
                          systemImage: "photo")
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
            .confirmationDialog(tk("Choose Poster Image Source"), isPresented: $showPosterSourceDialog, titleVisibility: .visible) {
                Button {
                    isPosterPhotosPickerPresented = true
                } label: {
                    Label(tk("Photo Library"), systemImage: "photo.on.rectangle")
                }
                Button {
                    isPosterDocumentPickerPresented = true
                } label: {
                    Label(tk("Choose from Files…"), systemImage: "folder")
                }
                Button(tk("Cancel"), role: .cancel) {}
            }
            .photosPicker(
                isPresented: $isPosterPhotosPickerPresented,
                selection: $selectedPoster,
                maxSelectionCount: 1,
                matching: .images
            )
            .onChange(of: selectedPoster) { _, items in
                guard let item = items.first else { return }
                Task {
                    if let image = await item.loadUIImage(maxDimension: 2560) {
                        await MainActor.run { vm.setPosterImage(image) }
                    }
                    await MainActor.run { selectedPoster = [] }
                }
            }
            .sheet(isPresented: $isPosterDocumentPickerPresented) {
                DocumentPickerView(allowedContentTypes: [
                    .image, .png, .jpeg, .heic,
                    UTType(filenameExtension: "webp") ?? .image,
                    UTType(filenameExtension: "tiff") ?? .image
                ]) { url in
                    if let data = try? Data(contentsOf: url),
                       let image = ImageEngine.safeImageFromData(data, maxDimension: 2560) {
                        vm.setPosterImage(image)
                    }
                }
            }

            if vm.posterImage != nil {
                Section(tk("Slicing Style")) {
                    VStack(alignment: .leading, spacing: 6) {
                        Picker(tk(""), selection: $vm.maskToCircles) {
                            Text(tk("Seamless Poster")).tag(false)
                            Text(tk("Circle Buttons")).tag(true)
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: vm.maskToCircles) { _, _ in
                            vm.updatePosterSlicing()
                        }

                        Text(tk(vm.maskToCircles ? "Artwork is clipped into individual circular button icons." : "Seamless artwork spans across dialer keys without circular cuts (Adobe Dog style)."))
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(.vertical, 2)
                }

                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(tk("Zoom & Framing"))
                                .font(.caption.bold())
                                .foregroundColor(.secondary)
                            Spacer()
                            Button(tk("Reset Position")) {
                                withAnimation(.spring()) {
                                    vm.resetPosterPosition()
                                }
                            }
                            .font(.caption2)
                            .buttonStyle(.borderless)
                        }

                        HStack(spacing: 8) {
                            Image(systemName: "minus.magnifyingglass")
                                .foregroundColor(.secondary)
                                .font(.caption)

                            Slider(value: $vm.posterZoom, in: 0.5...3.0, step: 0.05)
                                .onChange(of: vm.posterZoom) { _, _ in
                                    vm.updatePosterSlicing()
                                }

                            Image(systemName: "plus.magnifyingglass")
                                .foregroundColor(.secondary)
                                .font(.caption)

                            Text(String(format: "%.1fx", vm.posterZoom))
                                .font(.system(size: 12, weight: .semibold, design: .monospaced))
                                .frame(width: 38, alignment: .trailing)
                        }

                        HStack(spacing: 6) {
                            Image(systemName: "hand.draw")
                                .foregroundColor(.secondary)
                                .font(.caption2)
                            Text(tk("Drag anywhere on the dialer preview to reposition"))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 2)
                }
            }
        }
    }

    private var individualKeysSection: some View {
        Section(tk("Individual Keys")) {
            Text(tk("Tap a button row to assign a custom image."))
                .font(.caption)
                .foregroundStyle(.secondary)

            ForEach(KeypadLayout.allButtons) { btn in
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(Theme.card)
                            .frame(width: 44, height: 44)
                        if let img = vm.customKeys[btn.digit] {
                            Image(uiImage: img)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 44, height: 44)
                                .clipShape(Circle())
                        } else {
                            Text(btn.digit)
                                .font(.title3.bold())
                        }
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(LF("Key %@", btn.digit))
                            .font(.subheadline.weight(.medium))
                        if !btn.letters.isEmpty {
                            Text(btn.letters)
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Spacer()

                    if vm.customKeys[btn.digit] != nil {
                        Button(role: .destructive) {
                            vm.clearIndividualKey(digit: btn.digit)
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(.secondary)
                                .font(.title3)
                        }
                        .buttonStyle(.borderless)
                    } else {
                        Image(systemName: "plus.circle.fill")
                            .foregroundStyle(Theme.accent)
                            .font(.title3)
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    selectedDigitForPicker = btn.digit
                    showKeySourceDialog = true
                }
            }
        }
        .confirmationDialog(LF("Choose Key %@ Image Source", selectedDigitForPicker ?? ""), isPresented: $showKeySourceDialog, titleVisibility: .visible) {
            Button {
                isKeyPhotosPickerPresented = true
            } label: {
                Label(tk("Photo Library"), systemImage: "photo.on.rectangle")
            }
            Button {
                isKeyDocumentPickerPresented = true
            } label: {
                Label(tk("Choose from Files…"), systemImage: "folder")
            }
            Button(tk("Cancel"), role: .cancel) {
                selectedDigitForPicker = nil
            }
        }
        .photosPicker(
            isPresented: $isKeyPhotosPickerPresented,
            selection: $selectedKey,
            maxSelectionCount: 1,
            matching: .images
        )
        .onChange(of: selectedKey) { _, items in
            guard let item = items.first,
                  let digit = selectedDigitForPicker else {
                if items.isEmpty { selectedDigitForPicker = nil }
                return
            }
            let currentDigit = digit
            Task {
                if let image = await item.loadUIImage(maxDimension: 1024) {
                    await MainActor.run { vm.setIndividualKey(digit: currentDigit, image: image) }
                }
                await MainActor.run {
                    selectedKey = []
                    selectedDigitForPicker = nil
                }
            }
        }
        .sheet(isPresented: $isKeyDocumentPickerPresented) {
            DocumentPickerView(allowedContentTypes: [
                .image, .png, .jpeg, .heic,
                UTType(filenameExtension: "webp") ?? .image,
                UTType(filenameExtension: "tiff") ?? .image
            ]) { url in
                guard let digit = selectedDigitForPicker else { return }
                if let data = try? Data(contentsOf: url),
                   let image = ImageEngine.safeImageFromData(data, maxDimension: 1024) {
                    vm.setIndividualKey(digit: digit, image: image)
                }
                selectedDigitForPicker = nil
            }
        }
    }

    @ViewBuilder
    private var flashButton: some View {
        if case .running = vm.passthmFlashPhase {
            HStack(spacing: 10) {
                ProgressView()
                VStack(alignment: .leading, spacing: 4) {
                    Text(tk("Flashing Theme…")).font(.subheadline.bold())
                    ProgressView(value: vm.passthmFlashProgress)
                }
            }
            .padding(.vertical, 4)
        } else if case .done(let ok) = vm.passthmFlashPhase, !ok {
            Button {
                vm.flashPassthm()
            } label: {
                HStack(spacing: 8) {
                    Spacer()
                    Image(systemName: "arrow.clockwise")
                    Text(tk("Retry Flash Theme"))
                    Spacer()
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            }
            .buttonStyle(AirPrimaryButtonStyle())
            .tint(.orange)
            .disabled(!vm.canFlashPassthm)
        } else {
            Button {
                vm.flashPassthm()
            } label: {
                HStack(spacing: 8) {
                    Spacer()
                    Image(systemName: "bolt.fill")
                    Text(tk("Flash Theme to iPhone"))
                    Spacer()
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
            }
            .buttonStyle(AirPrimaryButtonStyle())
            .disabled(!vm.canFlashPassthm)
        }
    }
}

// MARK: - Keypad Preview (clean modern lock screen dialer preview)

struct KeypadPreviewView: View {
    @EnvironmentObject var vm: AppViewModel
    let keys: [String: UIImage]

    @State private var dragOffsetStart: CGPoint = .zero
    @State private var isDragging: Bool = false

    private func scaledPosterDimensions(for poster: UIImage, gridW: CGFloat, gridH: CGFloat) -> (width: CGFloat, height: CGFloat) {
        let imgW = poster.size.width
        let imgH = poster.size.height
        guard imgW > 0, imgH > 0 else { return (gridW, gridH) }

        let imgAspect = imgW / imgH
        let gridAspect = gridW / gridH

        if imgAspect > gridAspect {
            let h = gridH * vm.posterZoom
            return (width: h * imgAspect, height: h)
        } else {
            let w = gridW * vm.posterZoom
            return (width: w, height: w / imgAspect)
        }
    }

    var body: some View {
        let scale: CGFloat = 0.68
        let btnD: CGFloat = KeypadLayout.buttonDiameter * scale
        let colW: CGFloat = KeypadLayout.colWidth * scale
        let rowH: CGFloat = KeypadLayout.rowHeight * scale
        let gridW: CGFloat = KeypadLayout.gridWidth * scale
        let gridH: CGFloat = KeypadLayout.gridHeight * scale

        let isSeamlessPoster = (vm.passcodeMode == .themeCreator && vm.sliceMode == .posterSlice && !vm.maskToCircles && vm.posterImage != nil)

        ZStack {
            // Dark luxury frosted card backdrop
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(red: 0.07, green: 0.07, blue: 0.09))

            LinearGradient(
                colors: [Color.white.opacity(0.06), Color.clear, Color.black.opacity(0.35)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))

            VStack(spacing: 12) {
                // Keypad grid
                ZStack {
                    // Layer 1: Background wallpaper in Seamless Poster mode
                    if isSeamlessPoster, let poster = vm.posterImage {
                        let dims = scaledPosterDimensions(for: poster, gridW: gridW, gridH: gridH)
                        Image(uiImage: poster)
                            .resizable()
                            .frame(width: dims.width, height: dims.height)
                            .position(
                                x: gridW / 2.0 + (vm.posterOffset.x * scale),
                                y: gridH / 2.0 + (vm.posterOffset.y * scale)
                            )
                    }

                    // Layer 2: 10 Keypad buttons
                    ForEach(KeypadLayout.allButtons) { btn in
                        let cx = CGFloat(btn.col) * colW + colW / 2
                        let cy = CGFloat(btn.row) * rowH + rowH / 2

                        keypadButton(btn: btn, btnD: btnD, scale: scale, isSeamlessPoster: isSeamlessPoster)
                            .position(x: cx, y: cy)
                    }
                }
                .frame(width: gridW, height: gridH)
                .clipped()
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 1)
                        .onChanged { value in
                            if vm.passcodeMode == .themeCreator && vm.sliceMode == .posterSlice && vm.posterImage != nil {
                                if !isDragging {
                                    isDragging = true
                                    dragOffsetStart = vm.posterOffset
                                }
                                vm.posterOffset = CGPoint(
                                    x: dragOffsetStart.x + value.translation.width / scale,
                                    y: dragOffsetStart.y + value.translation.height / scale
                                )
                                vm.updatePosterSlicing()
                            }
                        }
                        .onEnded { _ in
                            isDragging = false
                            dragOffsetStart = vm.posterOffset
                        }
                )

                // Drag hint pill (only shown when dragging poster is possible)
                if vm.passcodeMode == .themeCreator && vm.sliceMode == .posterSlice && vm.posterImage != nil {
                    HStack(spacing: 5) {
                        Image(systemName: "hand.draw.fill")
                            .font(.system(size: 10))
                        Text(tk("Drag preview to reposition"))
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundStyle(.white.opacity(0.65))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(Color.white.opacity(0.08)))
                }
            }
            .padding(.vertical, 16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: (vm.passcodeMode == .themeCreator && vm.sliceMode == .posterSlice && vm.posterImage != nil) ? 320 : 295)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(Color.white.opacity(0.12), lineWidth: 1)
        )
    }

    @ViewBuilder
    private func keypadButton(btn: KeypadButtonGeometry, btnD: CGFloat, scale: CGFloat, isSeamlessPoster: Bool) -> some View {
        ZStack {
            if isSeamlessPoster {
                // Seamless mode: Frosted glass touch target ring
                Circle()
                    .fill(Color.white.opacity(0.12))
                    .frame(width: btnD, height: btnD)

                Circle()
                    .stroke(Color.white.opacity(0.35), lineWidth: 1.0)
                    .frame(width: btnD, height: btnD)

                VStack(spacing: 0) {
                    Text(btn.digit)
                        .font(.system(size: 26 * scale, weight: .light))
                        .foregroundStyle(.white.opacity(0.95))
                    if !btn.letters.isEmpty {
                        Text(btn.letters)
                            .font(.system(size: 8.5 * scale, weight: .semibold))
                            .tracking(0.8 * scale)
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }
            } else if let img = keys[btn.digit] {
                // Custom theme button: Pure artwork without clashing superimposed text!
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: btnD, height: btnD)

                Image(uiImage: img)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: btnD, height: btnD)
                    .clipShape(Circle())

                Circle()
                    .stroke(Color.white.opacity(0.25), lineWidth: 0.8)
                    .frame(width: btnD, height: btnD)
            } else {
                // Default iOS dialer style for unstyled buttons
                Circle()
                    .fill(Color.white.opacity(0.14))
                    .frame(width: btnD, height: btnD)

                Circle()
                    .stroke(Color.white.opacity(0.25), lineWidth: 0.8)
                    .frame(width: btnD, height: btnD)

                VStack(spacing: 0) {
                    Text(btn.digit)
                        .font(.system(size: 26 * scale, weight: .light))
                        .foregroundStyle(.white)
                    if !btn.letters.isEmpty {
                        Text(btn.letters)
                            .font(.system(size: 8.5 * scale, weight: .semibold))
                            .tracking(0.8 * scale)
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }
            }
        }
        .frame(width: btnD, height: btnD)
    }
}

// MARK: - Themes

struct ThemeOption: Identifiable {
    let id: String
    let name: String
    let accent: Color
    let accentDeep: Color
    let bg: Color
    let card: Color
    let card2: Color
    let onAccent: Color

    static let defaultID = "mint"
    static let storageKey = "aircard.theme"

    static let all: [ThemeOption] = [
        ThemeOption(id: "mint", name: "Mint",
                    accent: Color(red: 0.36, green: 0.85, blue: 0.93),
                    accentDeep: Color(red: 0.15, green: 0.66, blue: 0.80),
                    bg: Color(red: 0.035, green: 0.040, blue: 0.045),
                    card: Color(red: 0.105, green: 0.112, blue: 0.120),
                    card2: Color(red: 0.145, green: 0.153, blue: 0.165),
                    onAccent: Color.black.opacity(0.85)),
        ThemeOption(id: "green", name: "Green",
                    accent: Color(red: 0.13, green: 0.77, blue: 0.43),
                    accentDeep: Color(red: 0.05, green: 0.52, blue: 0.30),
                    bg: Color(red: 0.030, green: 0.043, blue: 0.036),
                    card: Color(red: 0.100, green: 0.115, blue: 0.106),
                    card2: Color(red: 0.140, green: 0.158, blue: 0.147),
                    onAccent: Color.white),
        ThemeOption(id: "ocean", name: "Ocean",
                    accent: Color(red: 0.30, green: 0.58, blue: 1.00),
                    accentDeep: Color(red: 0.12, green: 0.38, blue: 0.88),
                    bg: Color(red: 0.030, green: 0.038, blue: 0.070),
                    card: Color(red: 0.100, green: 0.112, blue: 0.150),
                    card2: Color(red: 0.140, green: 0.155, blue: 0.205),
                    onAccent: Color.white),
        ThemeOption(id: "violet", name: "Violet",
                    accent: Color(red: 0.63, green: 0.47, blue: 1.00),
                    accentDeep: Color(red: 0.43, green: 0.27, blue: 0.86),
                    bg: Color(red: 0.045, green: 0.034, blue: 0.070),
                    card: Color(red: 0.118, green: 0.104, blue: 0.150),
                    card2: Color(red: 0.160, green: 0.145, blue: 0.205),
                    onAccent: Color.white),
        ThemeOption(id: "sunset", name: "Sunset",
                    accent: Color(red: 1.00, green: 0.58, blue: 0.22),
                    accentDeep: Color(red: 0.90, green: 0.36, blue: 0.12),
                    bg: Color(red: 0.060, green: 0.040, blue: 0.032),
                    card: Color(red: 0.135, green: 0.110, blue: 0.098),
                    card2: Color(red: 0.180, green: 0.150, blue: 0.135),
                    onAccent: Color.black.opacity(0.85)),
        ThemeOption(id: "rose", name: "Rose",
                    accent: Color(red: 1.00, green: 0.40, blue: 0.58),
                    accentDeep: Color(red: 0.86, green: 0.20, blue: 0.42),
                    bg: Color(red: 0.062, green: 0.032, blue: 0.044),
                    card: Color(red: 0.140, green: 0.100, blue: 0.113),
                    card2: Color(red: 0.185, green: 0.138, blue: 0.154),
                    onAccent: Color.white)
    ]

    static func find(_ id: String) -> ThemeOption {
        for option in all where option.id == id { return option }
        return all[0]
    }

    static var current: ThemeOption {
        find(UserDefaults.standard.string(forKey: storageKey) ?? defaultID)
    }
}

// MARK: - Design system

enum Theme {
    static var bg: Color { ThemeOption.current.bg }
    static var card: Color { ThemeOption.current.card }
    static var card2: Color { ThemeOption.current.card2 }
    static var accent: Color { ThemeOption.current.accent }
    static var accentDeep: Color { ThemeOption.current.accentDeep }
    static var onAccent: Color { ThemeOption.current.onAccent }
    static let fill = Color.white.opacity(0.08)
    static let stroke = Color.white.opacity(0.08)
}

struct AirBackground: View {
    var body: some View {
        ZStack(alignment: .top) {
            Theme.bg
            LinearGradient(colors: [Theme.accent.opacity(0.16), Color.clear],
                           startPoint: .top,
                           endPoint: .bottom)
                .frame(height: 320)
        }
        .ignoresSafeArea()
    }
}

extension View {
    func airScreen() -> some View {
        self
            .scrollContentBackground(.hidden)
            .background(AirBackground())
    }

    func hubCard() -> some View {
        self
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(Theme.card)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(Theme.stroke, lineWidth: 1)
            )
    }
}

struct AirPrimaryButtonStyle: ButtonStyle {
    @Environment(\.controlSize) private var controlSize
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        let small = controlSize == .mini || controlSize == .small
        return configuration.label
            .font(small ? .caption.bold() : .subheadline.bold())
            .foregroundStyle(Theme.onAccent)
            .padding(.horizontal, small ? 10 : 16)
            .padding(.vertical, small ? 6 : 11)
            .background(
                RoundedRectangle(cornerRadius: small ? 9 : 14, style: .continuous)
                    .fill(.tint)
            )
            .opacity(isEnabled ? (configuration.isPressed ? 0.75 : 1.0) : 0.4)
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
    }
}

struct AirSecondaryButtonStyle: ButtonStyle {
    @Environment(\.controlSize) private var controlSize
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        let small = controlSize == .mini || controlSize == .small
        return configuration.label
            .font(small ? .caption.bold() : .subheadline.bold())
            .foregroundStyle(.tint)
            .padding(.horizontal, small ? 10 : 16)
            .padding(.vertical, small ? 6 : 11)
            .background(
                RoundedRectangle(cornerRadius: small ? 9 : 14, style: .continuous)
                    .fill(.tint)
                    .opacity(0.16)
            )
            .opacity(isEnabled ? (configuration.isPressed ? 0.7 : 1.0) : 0.4)
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
    }
}

enum AirAppearance {
    static func apply() {
        let base = UIFont.systemFont(ofSize: 32, weight: .heavy)
        let large: UIFont
        if let rounded = base.fontDescriptor.withDesign(.rounded) {
            large = UIFont(descriptor: rounded, size: 32)
        } else {
            large = base
        }

        let standard = UINavigationBarAppearance()
        standard.configureWithDefaultBackground()
        standard.titleTextAttributes = [.foregroundColor: UIColor.white]
        standard.largeTitleTextAttributes = [.foregroundColor: UIColor.white, .font: large]

        let edge = UINavigationBarAppearance()
        edge.configureWithTransparentBackground()
        edge.titleTextAttributes = [.foregroundColor: UIColor.white]
        edge.largeTitleTextAttributes = [.foregroundColor: UIColor.white, .font: large]

        UINavigationBar.appearance().standardAppearance = standard
        UINavigationBar.appearance().compactAppearance = standard
        UINavigationBar.appearance().scrollEdgeAppearance = edge
    }
}

// MARK: - Home hub

enum HubColors {
    static let blue: [Color] = [Color(red: 0.30, green: 0.55, blue: 1.00), Color(red: 0.20, green: 0.40, blue: 0.95)]
    static let green: [Color] = [Color(red: 0.45, green: 0.88, blue: 0.52), Color(red: 0.28, green: 0.72, blue: 0.40)]
    static let orange: [Color] = [Color(red: 1.00, green: 0.66, blue: 0.30), Color(red: 0.95, green: 0.50, blue: 0.20)]
    static let teal: [Color] = [Color(red: 0.40, green: 0.85, blue: 0.95), Color(red: 0.20, green: 0.68, blue: 0.82)]
}

func hubDeviceModel() -> String {
    var sys = utsname()
    uname(&sys)
    let id = Mirror(reflecting: sys.machine).children.reduce("") { acc, element in
        guard let v = element.value as? Int8, v != 0 else { return acc }
        return acc + String(UnicodeScalar(UInt8(bitPattern: v)))
    }
    let names: [String: String] = [
        "iPhone12,1": "iPhone 11", "iPhone12,3": "iPhone 11 Pro", "iPhone12,5": "iPhone 11 Pro Max",
        "iPhone12,8": "iPhone SE (2nd gen)",
        "iPhone13,1": "iPhone 12 mini", "iPhone13,2": "iPhone 12",
        "iPhone13,3": "iPhone 12 Pro", "iPhone13,4": "iPhone 12 Pro Max",
        "iPhone14,4": "iPhone 13 mini", "iPhone14,5": "iPhone 13",
        "iPhone14,2": "iPhone 13 Pro", "iPhone14,3": "iPhone 13 Pro Max",
        "iPhone14,6": "iPhone SE (3rd gen)",
        "iPhone14,7": "iPhone 14", "iPhone14,8": "iPhone 14 Plus",
        "iPhone15,2": "iPhone 14 Pro", "iPhone15,3": "iPhone 14 Pro Max",
        "iPhone15,4": "iPhone 15", "iPhone15,5": "iPhone 15 Plus",
        "iPhone16,1": "iPhone 15 Pro", "iPhone16,2": "iPhone 15 Pro Max",
        "iPhone17,3": "iPhone 16", "iPhone17,4": "iPhone 16 Plus",
        "iPhone17,1": "iPhone 16 Pro", "iPhone17,2": "iPhone 16 Pro Max",
        "iPhone17,5": "iPhone 16e"
    ]
    return names[id] ?? (id.isEmpty ? "iPhone" : id)
}

struct HubTile: View {
    let symbol: String
    let colors: [Color]

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing))
            Image(systemName: symbol)
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(Color.white)
        }
        .frame(width: 44, height: 44)
    }
}

struct HubRowLabel: View {
    let symbol: String
    let colors: [Color]
    let title: String
    var subtitle: String? = nil
    var showChevron: Bool = true
    var titleColor: Color = .primary

    var body: some View {
        HStack(spacing: 14) {
            HubTile(symbol: symbol, colors: colors)
            VStack(alignment: .leading, spacing: 3) {
                Text(tk(title))
                    .font(.headline)
                    .foregroundStyle(titleColor)
                if let subtitle = subtitle {
                    Text(tk(subtitle))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }
            }
            Spacer(minLength: 8)
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.footnote.bold())
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(14)
        .hubCard()
        .contentShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

struct HubLink<Destination: View>: View {
    let symbol: String
    let colors: [Color]
    let title: String
    let subtitle: String
    let destination: () -> Destination

    init(symbol: String, colors: [Color], title: String, subtitle: String,
         @ViewBuilder destination: @escaping () -> Destination) {
        self.symbol = symbol
        self.colors = colors
        self.title = title
        self.subtitle = subtitle
        self.destination = destination
    }

    var body: some View {
        NavigationLink {
            destination()
        } label: {
            HubRowLabel(symbol: symbol, colors: colors, title: title, subtitle: subtitle)
        }
        .buttonStyle(.plain)
    }
}

struct HubSectionTitle: View {
    let symbol: String
    let title: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: symbol)
                .font(.system(size: 15, weight: .semibold))
            Text(tk(title))
                .font(.system(size: 17, weight: .semibold, design: .rounded))
        }
        .foregroundStyle(.secondary)
        .padding(.top, 14)
        .padding(.horizontal, 4)
    }
}

struct HubStatusRow: View {
    let symbol: String
    let ok: Bool
    let title: String
    let subtitle: String
    var showChevron: Bool = false

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle().fill((ok ? Color.green : Color.orange).opacity(0.18))
                Image(systemName: symbol)
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(ok ? Color.green : Color.orange)
            }
            .frame(width: 50, height: 50)
            VStack(alignment: .leading, spacing: 3) {
                Text(tk(title)).font(.headline)
                Text(tk(subtitle))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
            }
            Spacer(minLength: 8)
            if showChevron {
                Image(systemName: "chevron.right")
                    .font(.footnote.bold())
                    .foregroundStyle(.tertiary)
            } else {
                Circle()
                    .fill(ok ? Color.green : Color.orange)
                    .frame(width: 9, height: 9)
            }
        }
        .contentShape(Rectangle())
    }
}

struct HubLogScreen: View {
    @EnvironmentObject var vm: AppViewModel

    var body: some View {
        ScrollView {
            CompactLogView(
                title: LF("Activity Log (%lld lines)", vm.log.count),
                lines: vm.log,
                onClear: { vm.log.removeAll() }
            )
            .padding(16)
        }
        .airScreen()
        .navigationTitle(tk("System Log"))
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HomeView: View {
    @EnvironmentObject var vm: AppViewModel
    @Binding var showThemes: Bool
    @Binding var showMond: Bool
    @AppStorage(ThemeOption.storageKey) private var themeID: String = ThemeOption.defaultID
    @AppStorage(AppLanguage.storageKey) private var lang: String = AppLanguage.systemDefault
    @Environment(\.scenePhase) private var scenePhase
    @State private var showRespringConfirm = false
    private let ticker = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

    init(showThemes: Binding<Bool>, showMond: Binding<Bool>) {
        _showThemes = showThemes
        _showMond = showMond
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    header
                    statusStrip
                    deviceBanner
                    bento
                }
                .padding(.horizontal, 18)
                .padding(.bottom, 32)
            }
            .airScreen()
            .toolbar(.hidden, for: .navigationBar)
            .confirmationDialog(tk("Run Respring?"),
                                isPresented: $showRespringConfirm,
                                titleVisibility: .visible) {
                Button(tk("Respring")) { vm.respringDevice() }
                Button(tk("Cancel"), role: .cancel) {}
            }
            .onAppear {
                vm.refreshNetworkStatus()
                vm.refreshPairingFile()
            }
            .refreshable {
                vm.refreshNetworkStatus()
                vm.refreshPairingFile()
            }
            .onReceive(ticker) { _ in vm.pollNetworkStatus() }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active { vm.refreshNetworkStatus() }
            }
        }
    }

    private var vpnSubtitle: String {
        if vm.vpnUp {
            if let t = NetworkStatus.activeTunnel(deviceIP: vm.deviceIP) {
                return LF("Tunnel %@ · %@", t.name, t.ip)
            }
            return L("Tunnel is ready")
        }
        return L("Open LocalDevVPN and tap Connect")
    }

    private var statusCaption: String {
        let pairing = vm.hasPairingFile ? vm.pairingFileName : L("Not paired")
        return "VPN: \(vpnSubtitle)  ·  \(pairing)"
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Text(tk("AirCard"))
                        .font(.system(size: 30, weight: .black, design: .monospaced))
                    Rectangle()
                        .fill(Theme.accent)
                        .frame(width: 10, height: 24)
                }
                Link(destination: URL(string: "https://t.me/mtech2027")!) {
                    HStack(spacing: 4) {
                        Text(tk("by Mtech"))
                        Image(systemName: "arrow.up.right")
                    }
                    .font(.system(size: 12, weight: .semibold, design: .monospaced))
                    .foregroundStyle(Theme.accent)
                }
            }
            Spacer()
            HStack(spacing: 10) {
                Button {
                    lang = (lang == "ru") ? "en" : "ru"
                } label: {
                    Text(verbatim: lang.uppercased())
                        .font(.system(size: 13, weight: .heavy, design: .monospaced))
                        .frame(width: 44, height: 44)
                        .background(Circle().fill(Theme.card))
                        .overlay(Circle().stroke(Theme.stroke, lineWidth: 1))
                }
                .buttonStyle(.plain)
                Button {
                    showThemes = true
                } label: {
                    Image(systemName: "paintpalette.fill")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 44, height: 44)
                        .background(Circle().fill(Theme.card))
                        .overlay(Circle().stroke(Theme.stroke, lineWidth: 1))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 24)
        .padding(.horizontal, 2)
    }

    private func statusChip(_ title: String, ok: Bool) -> some View {
        HStack(spacing: 8) {
            Circle()
                .fill(ok ? Color.green : Color.orange)
                .frame(width: 8, height: 8)
                .shadow(color: (ok ? Color.green : Color.orange).opacity(0.8), radius: 4)
            Text(tk(title))
                .font(.system(size: 13, weight: .semibold, design: .monospaced))
                .foregroundStyle(Color.primary)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Theme.card))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(Theme.stroke, lineWidth: 1))
    }

    private var statusStrip: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                statusChip("Wi-Fi", ok: vm.wifiUp)
                if vm.vpnUp {
                    statusChip("VPN", ok: true)
                } else {
                    Link(destination: URL(string: "localdevvpn://")!) {
                        statusChip("VPN", ok: false)
                    }
                }
                NavigationLink {
                    PairingTab()
                } label: {
                    statusChip("Pairing", ok: vm.hasPairingFile)
                }
                .buttonStyle(.plain)
            }
            Text(statusCaption)
                .font(.system(size: 11, design: .monospaced))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)
        }
    }

    private var deviceBanner: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text(hubDeviceModel())
                    .font(.system(size: 22, weight: .bold, design: .monospaced))
                Text("iOS \(UIDevice.current.systemVersion)")
                    .font(.system(size: 15, design: .monospaced))
                    .foregroundStyle(.secondary)
                Text(tk("AirLift · iOS 18.0 – 27.2 beta 2"))
                    .font(.system(size: 11, weight: .semibold, design: .monospaced))
                    .foregroundStyle(Theme.accent)
                    .padding(.top, 4)
            }
            Spacer(minLength: 8)
            Image(systemName: "iphone")
                .font(.system(size: 54, weight: .ultraLight))
                .foregroundStyle(Theme.accent)
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Theme.card))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Theme.accent.opacity(0.35), lineWidth: 1)
        )
    }

    private var bento: some View {
        VStack(spacing: 12) {
            NavigationLink {
                PairingTab()
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "link")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(Theme.accent)
                        .frame(width: 44)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(tk("Pairing"))
                            .font(.system(size: 16, weight: .bold))
                        Text(vm.hasPairingFile ? vm.pairingFileName : L("Import a file or pair on this device"))
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.leading)
                    }
                    Spacer(minLength: 8)
                    Circle()
                        .fill(vm.hasPairingFile ? Color.green : Color.orange)
                        .frame(width: 9, height: 9)
                    Image(systemName: "chevron.right")
                        .font(.footnote.bold())
                        .foregroundStyle(.tertiary)
                }
                .padding(16)
                .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Theme.card))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(Theme.accent.opacity(0.35), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
            Button {
                showMond = true
            } label: {
                HStack(spacing: 14) {
                    Image(systemName: "square.stack.3d.up.fill")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .frame(width: 44)
                    VStack(alignment: .leading, spacing: 3) {
                        Text("mond")
                            .font(.system(size: 16, weight: .bold, design: .monospaced))
                            .foregroundStyle(Color.white)
                        Text(tk("Open the second app"))
                            .font(.system(size: 12))
                            .foregroundStyle(Color.white.opacity(0.75))
                    }
                    Spacer(minLength: 8)
                    Image(systemName: "arrow.up.right")
                        .font(.footnote.bold())
                        .foregroundStyle(Color.white.opacity(0.85))
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(LinearGradient(colors: [Theme.accentDeep, Color.black.opacity(0.85)],
                                             startPoint: .topLeading,
                                             endPoint: .bottomTrailing))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(Theme.accent.opacity(0.4), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
            HStack(spacing: 12) {
                NavigationLink {
                    WalletCardsTab()
                } label: {
                    BentoTile(symbol: "creditcard.fill",
                              title: "Wallet Cards",
                              subtitle: "Custom skins for Apple Pay cards")
                }
                .buttonStyle(.plain)
                NavigationLink {
                    PasscodeThemeTab()
                } label: {
                    BentoTile(symbol: "circle.grid.3x3.fill",
                              title: "Passcode Screen Themes",
                              subtitle: "Create your own passcode keypad style")
                }
                .buttonStyle(.plain)
            }
            HStack(spacing: 12) {
                NavigationLink {
                    TendiesView()
                } label: {
                    BentoTile(symbol: "photo.stack.fill",
                              title: "Animated Wallpapers",
                              subtitle: "Import .tendies packs and reset collections")
                }
                .buttonStyle(.plain)
                Button {
                    showRespringConfirm = true
                } label: {
                    BentoTile(symbol: "arrow.clockwise",
                              title: "Respring",
                              subtitle: "Quick restart")
                }
                .buttonStyle(.plain)
            }
            NavigationLink {
                HubLogScreen()
            } label: {
                HStack(spacing: 12) {
                    Image(systemName: "text.alignleft")
                        .foregroundStyle(Theme.accent)
                    Text(tk("System Log"))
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
    }
}

struct BentoTile: View {
    let symbol: String
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Image(systemName: symbol)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(Theme.accent)
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.tertiary)
            }
            Spacer(minLength: 12)
            Text(tk(title))
                .font(.system(size: 16, weight: .bold))
                .multilineTextAlignment(.leading)
            Text(tk(subtitle))
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.leading)
                .lineLimit(3)
                .padding(.top, 3)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 156, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Theme.card))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(Theme.stroke, lineWidth: 1))
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

// MARK: - Theme picker

struct ThemeSwatchCard: View {
    let option: ThemeOption
    let selected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: -6) {
                Circle().fill(option.accent).frame(width: 28, height: 28)
                Circle().fill(option.accentDeep).frame(width: 28, height: 28)
                Circle().fill(option.card)
                    .frame(width: 28, height: 28)
                    .overlay(Circle().stroke(Color.white.opacity(0.25), lineWidth: 1))
            }
            HStack {
                Text(tk(option.name))
                    .font(.subheadline.bold())
                    .foregroundStyle(Color.white)
                Spacer()
                if selected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(option.accent)
                }
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(option.bg))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(selected ? option.accent : Color.white.opacity(0.12),
                        lineWidth: selected ? 2 : 1)
        )
    }
}

struct ThemePickerSheet: View {
    @AppStorage(ThemeOption.storageKey) private var themeID: String = ThemeOption.defaultID
    @Environment(\.dismiss) private var dismiss

    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(ThemeOption.all) { option in
                        Button {
                            themeID = option.id
                        } label: {
                            ThemeSwatchCard(option: option, selected: option.id == themeID)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .airScreen()
            .navigationTitle(tk("Appearance"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(tk("Done")) { dismiss() }
                }
            }
        }
        .id(themeID)
        .tint(Theme.accent)
        .preferredColorScheme(.dark)
        .presentationDetents([.medium, .large])
    }
}


// MARK: - Localization helpers

enum AppLanguage {
    static let storageKey = "aircard.lang"

    /// First launch is Russian; English stays one tap away in the header.
    static var systemDefault: String { "ru" }

    static var current: String {
        let saved = UserDefaults.standard.string(forKey: storageKey) ?? systemDefault
        return ["en", "ru"].contains(saved) ? saved : systemDefault
    }
}

/// Translates a string for the language chosen inside the app.
func L(_ key: String) -> String {
    tr(key)
}
func LF(_ key: String, _ args: CVarArg...) -> String {
    String(format: L(key), arguments: args)
}

// MARK: - Built-in translations (no bundle resources needed)

func tr(_ key: String) -> String {
    if AppLanguage.current == "ru", let value = AppStrings.ru[key] {
        return value
    }
    return key
}

func tk(_ key: String) -> LocalizedStringKey {
    LocalizedStringKey(tr(key))
}

enum AppStrings {
    static let ru: [String: String] = [
        "AirCard-iOS": "AirCard-iOS",
        "Apple Wallet Skins & Passcode Themes (iOS 18.0 – 27.2 b2)": "Скины Apple Wallet и темы пароля (iOS 18.0 – 27.2 b2)",
        "@mak5er": "@mak5er",
        "Lead & Core Developer": "Ведущий и основной разработчик",
        "Chief": "Автор",
        "@merybist": "@merybist",
        "Base IPA Developer": "Разработчик базового IPA",
        "Base": "База",
        "Core Exploit": "Основной эксплойт",
        "airlift (AirTraffic sync sandbox escape)": "airlift (обход песочницы через AirTraffic sync)",
        "Passcode Themes": "Темы пароля",
        ".passthm standard (Cowabunga / Nugget)": "Стандарт .passthm (Cowabunga / Nugget)",
        "NeoSpring & PosterBoard": "NeoSpring и PosterBoard",
        "SpringBoard reload & .tendies wallpapers (@neonmodder123, @skadz108, @rooootdev)": "Перезапуск SpringBoard и обои .tendies (@neonmodder123, @skadz108, @rooootdev)",
        "@mtech": "@mtech",
        "Fork, redesign & localization": "Форк, редизайн и локализация",
        "Fork": "Форк",
        "Credits": "Авторы",
        "Done": "Готово",
        "Where to find your pairing file": "Где найти файл сопряжения",
        "AirCard-iOS can import pairing files exported by SideStore, LiveContainer, iLoader, or your computer.": "AirCard-iOS может импортировать файлы сопряжения, экспортированные SideStore, LiveContainer, iLoader или компьютером.",
        "SideStore": "SideStore",
        "Recommended": "Рекомендуется",
        "SideStore automatically creates a pairing file during setup. You can pick it directly in the Files app:": "SideStore автоматически создаёт файл сопряжения при настройке. Его можно выбрать прямо в приложении «Файлы»:",
        "Path in Files app:": "Путь в приложении «Файлы»:",
        "On My iPhone › SideStore › ALTPairingFile.mobiledevicepairing": "На iPhone › SideStore › ALTPairingFile.mobiledevicepairing",
        "LiveContainer (SideStore inside)": "LiveContainer (SideStore внутри)",
        "If you run SideStore inside LiveContainer, the pairing file is stored inside LiveContainer's app storage:": "Если SideStore запущен внутри LiveContainer, файл сопряжения хранится в хранилище приложения LiveContainer:",
        "On My iPhone › LiveContainer › SideStore › Documents › ALTPairingFile.mobiledevicepairing": "На iPhone › LiveContainer › SideStore › Documents › ALTPairingFile.mobiledevicepairing",
        "iLoader / Jitterbug / AltStore": "iLoader / Jitterbug / AltStore",
        "• In iLoader: Settings › Export Pairing File › save to Files.\n• In Jitterbug: Export your <UDID>.mobiledevicepairing.\n• On PC/Mac: Run jitterbugpair or export from SideServer / AltServer, then AirDrop to your iPhone.": "• В iLoader: Настройки › Экспорт файла сопряжения › сохранить в «Файлы».\n• В Jitterbug: экспортируйте <UDID>.mobiledevicepairing.\n• На ПК/Mac: запустите jitterbugpair или экспортируйте из SideServer / AltServer, затем отправьте на iPhone через AirDrop.",
        "Manual Drop in Files App": "Вручную через приложение «Файлы»",
        "You can also copy any .mobiledevicepairing or .plist file directly into:": "Также можно скопировать файл .mobiledevicepairing или .plist прямо в:",
        "Files app › On My iPhone › AirCard-iOS": "Файлы › На iPhone › AirCard-iOS",
        "It will immediately appear under 'Discovered in Documents' in AirCard-iOS.": "Он сразу появится в разделе «Найдено в документах» в AirCard-iOS.",
        "Import Pairing File Now": "Импортировать файл сопряжения",
        "Pairing Guide": "Инструкция по сопряжению",
        "Copied": "Скопировано",
        "Copy": "Копировать",
        "Notice": "Уведомление",
        "Success! 🎉": "Готово! 🎉",
        "iOS \\(ProcessInfo.processInfo.operatingSystemVersion.majorVersion) · v1.3.2": "iOS \\(ProcessInfo.processInfo.operatingSystemVersion.majorVersion) · v1.3.2",
        "Apply custom wallet card skins and passcode themes on-device. Supports iOS 18.0 – 27.2 beta 2 (iOS 27.2 beta 3+ patched).": "Применяйте свои скины карт Wallet и темы пароля прямо на устройстве. Поддержка iOS 18.0 – 27.2 beta 2 (в iOS 27.2 beta 3+ уязвимость закрыта).",
        "iOS 27.2 beta 3 or newer detected: Apple patched the AirTraffic exploit on this version. Operations will likely fail.": "Обнаружена iOS 27.2 beta 3 или новее: Apple закрыла эксплойт AirTraffic в этой версии. Операции, скорее всего, не сработают.",
        "Network": "Сеть",
        "Active Pairing": "Активное сопряжение",
        "Ready to exploit ✅": "Готово к работе ✅",
        "\\(vm.pairingFileName) (\\(vm.pairingFileSizeString))": "\\(vm.pairingFileName) (\\(vm.pairingFileSizeString))",
        "Not Paired": "Не сопряжено",
        "Pair on this iPhone below or import a pairing file.": "Сопрягите этот iPhone ниже или импортируйте файл сопряжения.",
        "Import a pairing file from SideStore, iLoader, or PC below.": "Импортируйте файл сопряжения из SideStore, iLoader или ПК ниже.",
        "Delete Pairing File": "Удалить файл сопряжения",
        "Delete pairing session?": "Удалить сессию сопряжения?",
        "Delete Pairing": "Удалить сопряжение",
        "Cancel": "Отмена",
        "The active pairing credentials will be removed so you can re-pair or import another file.": "Активные данные сопряжения будут удалены, после чего можно будет сопрячься заново или импортировать другой файл.",
        "Pairing File": "Файл сопряжения",
        "Import Pairing File…": "Импорт файла сопряжения…",
        "Where to find SideStore / LiveContainer pairing file?": "Где найти файл сопряжения SideStore / LiveContainer?",
        "Supports .mobiledevicepairing, .plist, or .mobilepair exported from SideStore, iLoader, AltStore, Jitterbug, or Mac/PC.": "Поддерживаются файлы .mobiledevicepairing, .plist или .mobilepair, экспортированные из SideStore, iLoader, AltStore, Jitterbug или с Mac/ПК.",
        "Discovered in Documents:": "Найдено в документах:",
        "Use": "Выбрать",
        "Pair on This iPhone": "Сопряжение на этом iPhone",
        "Starting local pairing host…": "Запуск локального хоста сопряжения…",
        "ENTER THIS PIN ON THIS IPHONE:": "ВВЕДИТЕ ЭТОТ PIN НА ЭТОМ IPHONE:",
        "Settings › Privacy & Security › Developer Mode › Pair with AirCard-iOS": "Настройки › Конфиденциальность и безопасность › Режим разработчика › Сопряжение с AirCard-iOS",
        "Open Settings App Now": "Открыть Настройки",
        "Cancel Pairing": "Отменить сопряжение",
        "Re-Pair This iPhone": "Пересопрячь этот iPhone",
        "Pair This iPhone": "Сопрячь этот iPhone",
        "Activity Log (%lld lines)": "Журнал действий (строк: %lld)",
        "Loopback VPN Active": "Loopback VPN активен",
        "Loopback VPN Not Detected": "Loopback VPN не обнаружен",
        "RSD tunnel ready — exploit will connect.": "Туннель RSD готов — эксплойт подключится.",
        "Connect LocalDevVPN before running flashes.": "Подключите LocalDevVPN перед прошивкой.",
        "Setup LocalDevVPN:": "Настройка LocalDevVPN:",
        "1. Open LocalDevVPN app and tap Connect.": "1. Откройте приложение LocalDevVPN и нажмите «Подключиться».",
        "2. Return to AirCard-iOS — status indicator turns green.": "2. Вернитесь в AirCard-iOS — индикатор статуса станет зелёным.",
        "Launch LocalDevVPN": "Открыть LocalDevVPN",
        "Device IP:": "IP устройства:",
        "Assign Card Skin": "Назначить скин карты",
        "Tap to choose photo": "Нажмите, чтобы выбрать фото",
        "Rename Card": "Переименовать карту",
        "Card Name (e.g. Monobank)": "Название карты (например, Monobank)",
        "Save": "Сохранить",
        "Enter a custom display name or bank name for this card.": "Укажите своё название или банк для этой карты.",
        "Wallet Cards (%lld)": "Карты Wallet (%lld)",
        "Stop Scan": "Остановить сканирование",
        "Scan Cards": "Сканировать карты",
        "Add Card Manually": "Добавить карту вручную",
        "Set Skin for All Cards...": "Задать скин для всех карт…",
        "Select All": "Выбрать все",
        "Deselect All": "Снять выделение",
        "Clear All Cards": "Удалить все карты",
        "Credits & Donate": "Авторы",
        "Choose Image Source": "Выберите источник изображения",
        "Photo Library": "Фотопленка",
        "Choose from Files…": "Выбрать из «Файлов»…",
        "Couldn't Load Photo": "Не удалось загрузить фото",
        "Choose another image or try downloading the photo to your iPhone first.": "Выберите другое изображение или сначала загрузите фото на iPhone.",
        "Live Scanner Active": "Сканер работает",
        "Scanner Status": "Статус сканера",
        "Stop": "Стоп",
        "Flash Log (%lld lines)": "Журнал прошивки (строк: %lld)",
        "Flashing…": "Прошивка…",
        "Retry": "Повторить",
        "Flash": "Прошить",
        "No Cards Detected Yet": "Карты пока не обнаружены",
        "Tap **Scan Cards** in the toolbar above.": "Нажмите **«Сканировать карты»** на панели выше.",
        "On this iPhone, **double-click the Side button** (Apple Pay), authenticate with **Face ID**, and **tap your card**.": "На этом iPhone **дважды нажмите боковую кнопку** (Apple Pay), подтвердите через **Face ID** и **приложите карту**.",
        "Your card will appear here automatically!": "Ваша карта появится здесь автоматически!",
        "Add Manually": "Добавить вручную",
        "Card Hash": "Хеш карты",
        "Paste card hash (e.g. M6nDwZrkYbFl…)": "Вставьте хеш карты (например, M6nDwZrkYbFl…)",
        "You can add multiple hashes at once — separate them with spaces, commas, or newlines.": "Можно добавить сразу несколько хешей — разделяйте их пробелами, запятыми или переносами строк.",
        "Add Card": "Добавить карту",
        "Add": "Добавить",
        "Mode": "Режим",
        "Passcode Theme": "Тема пароля",
        "Themes in App Folder (On My iPhone › AirCard-iOS)": "Темы в папке приложения (На iPhone › AirCard-iOS)",
        "Load": "Загрузить",
        "Browse Files": "Обзор файлов",
        "Choose .passthm from Files…": "Выбрать .passthm из «Файлов»…",
        "Change .passthm…": "Сменить .passthm…",
        "Clear": "Очистить",
        "Interactive Lock Screen Preview": "Интерактивное превью экрана блокировки",
        "Theme Information": "Информация о теме",
        "Files in theme": "Файлов в теме",
        "\\(theme.fileCount)": "\\(theme.fileCount)",
        "Digits styled": "Оформлено цифр",
        "\\(theme.keysPreview.count) keys": "клавиш: \\(theme.keysPreview.count)",
        "Edit in Theme Creator": "Изменить в конструкторе тем",
        "Remove / Unload Theme": "Удалить / выгрузить тему",
        "Flashing Theme…": "Прошивка темы…",
        "Retry Flash Theme": "Повторить прошивку темы",
        "Flash Theme to iPhone": "Прошить тему на iPhone",
        "Flash & Language Target": "Цель прошивки и язык",
        "System Caches": "Системные кэши",
        "TelephonyUI-10 (iOS 18+)": "TelephonyUI-10 (iOS 18+)",
        "TelephonyUI-10": "TelephonyUI-10",
        "TelephonyUI-9 (iOS 16–17)": "TelephonyUI-9 (iOS 16–17)",
        "TelephonyUI-9": "TelephonyUI-9",
        "TelephonyUI-8 (iOS 14–15)": "TelephonyUI-8 (iOS 14–15)",
        "TelephonyUI-8": "TelephonyUI-8",
        "Universal (All)": "Универсально (все)",
        "System Language": "Системный язык",
        "Font Weight / Style": "Насыщенность / стиль шрифта",
        "Universal mode flashes ~600 files for all languages & Bold text. Selecting a specific language (e.g. Ukrainian) speeds up flashing dramatically.": "Универсальный режим прошивает ~600 файлов для всех языков и жирного текста. Выбор конкретного языка (например, украинского) значительно ускоряет прошивку.",
        "Fast mode selected: only targets %@ with %@.": "Выбран быстрый режим: затронет только %@ с %@.",
        "Slice Mode": "Режим нарезки",
        "Export .passthm...": "Экспорт .passthm…",
        "Clear All": "Очистить всё",
        "Poster Image": "Изображение постера",
        "Select Photo for Keypad…": "Выбрать фото для клавиатуры…",
        "Change Photo…": "Сменить фото…",
        "Choose Poster Image Source": "Выберите источник изображения постера",
        "Slicing Style": "Стиль нарезки",
        "Seamless Poster": "Сплошной постер",
        "Circle Buttons": "Круглые кнопки",
        "Artwork is clipped into individual circular button icons.": "Изображение нарезается на отдельные круглые иконки кнопок.",
        "Seamless artwork spans across dialer keys without circular cuts (Adobe Dog style).": "Изображение растягивается по клавишам без круглой нарезки (стиль Adobe Dog).",
        "Zoom & Framing": "Масштаб и кадрирование",
        "Reset Position": "Сбросить позицию",
        "Drag anywhere on the dialer preview to reposition": "Перетащите в любом месте превью клавиатуры, чтобы сместить изображение",
        "Individual Keys": "Отдельные клавиши",
        "Tap a button row to assign a custom image.": "Нажмите на строку кнопки, чтобы назначить своё изображение.",
        "Choose Key %@ Image Source": "Источник изображения для клавиши %@",
        "Drag preview to reposition": "Перетащите превью, чтобы сместить",
        "Mint": "Мята",
        "Green": "Зелёная",
        "Ocean": "Океан",
        "Violet": "Фиолет",
        "Sunset": "Закат",
        "Rose": "Роза",
        "System Log": "Журнал системы",
        "Network & Pairing": "Сеть и сопряжение",
        "Features": "Функции",
        "Wallet Cards": "Карты Apple Pay",
        "Custom skins for Apple Pay cards": "Собственные оформления карт Apple Pay",
        "Passcode Screen Themes": "Темы экрана блокировки",
        "Create your own passcode keypad style": "Создайте собственный стиль цифровой клавиатуры",
        "Animated Wallpapers": "Анимированные обои",
        "Import .tendies packs and reset collections": "Импорт пакетов .tendies и управление коллекциями",
        "Actions": "Действия",
        "Quick Restart (Respring)": "Быстрый перезапуск (Respring)",
        "Diagnostics": "Диагностика",
        "View and export app logs": "Просмотр и экспорт логов работы приложения",
        "Run Respring?": "Выполнить Respring?",
        "Respring": "Перезапуск интерфейса",
        "Tunnel %@ · %@": "Туннель %@ · %@",
        "Tunnel is ready": "Туннель готов к работе",
        "Open LocalDevVPN and tap Connect": "Откройте LocalDevVPN и нажмите «Подключиться»",
        "AirCard": "AirCard",
        "by Mtech": "от Mtech",
        "iOS \\(UIDevice.current.systemVersion)": "iOS \\(UIDevice.current.systemVersion)",
        "AirLift": "AirLift",
        "iOS 18.0 – 27.2 beta 2": "iOS 18.0 – 27.2 beta 2",
        "Appearance": "Тема оформления",
        "Language": "Язык",
        "English": "English",
        "Wi-Fi connected": "Wi-Fi подключён",
        "Wi-Fi not connected": "Wi-Fi не подключён",
        "Wireless interface available": "Беспроводной интерфейс доступен",
        "Connect to a Wi-Fi network": "Подключитесь к сети Wi-Fi",
        "Local Dev VPN active": "Local Dev VPN активен",
        "Local Dev VPN off": "Local Dev VPN отключён",
        "Open LocalDevVPN": "Открыть LocalDevVPN",
        "Pairing active": "Сопряжение активно",
        "Not paired": "Нет сопряжения",
        "Import a file or pair on this device": "Импортируйте файл или сопрягите на устройстве",
        "Choose .tendies from Files…": "Выбрать .tendies из «Файлов»…",
        "Import More Wallpapers…": "Импортировать ещё обои…",
        "PosterBoard container will be auto-detected automatically on flash.": "Контейнер PosterBoard будет определён автоматически при прошивке.",
        "Target: PosterBoard container detected ✅": "Цель: контейнер PosterBoard обнаружен ✅",
        "Force PosterBoard Cache Refresh": "Принудительно обновить кэш PosterBoard",
        "Resets file protections so iOS re-indexes wallpapers immediately": "Сбрасывает защиту файлов, чтобы iOS сразу переиндексировала обои",
        "%lld Wallpapers Imported": "Импортировано обоев: %lld",
        "Wallpapers Gallery": "Галерея обоев",
        "No .tendies wallpapers loaded yet": "Обои .tendies пока не загружены",
        "Tap 'Choose .tendies from Files' or copy wallpapers into On My iPhone › AirCard-iOS.": "Нажмите «Выбрать .tendies из Файлов» или скопируйте обои в На iPhone › AirCard-iOS.",
        "Flashing Wallpapers…": "Прошивка обоев…",
        "Flash 1 Wallpaper": "Прошить 1 обои",
        "Flash %lld Wallpapers": "Прошить обоев: %lld",
        "Respring (NeoSpring)": "Respring (NeoSpring)",
        "Flashing will automatically trigger NeoSpring to respring the device and apply your new wallpapers.": "Прошивка автоматически запустит NeoSpring для перезапуска устройства и применения новых обоев.",
        "Wallpapers": "Обои",
        "1 item": "1 элемент",
        "%lld items": "элементов: %lld",
        "Information": "Информация",
        "Name": "Название",
        "File Name": "Имя файла",
        "Type": "Тип",
        "Descriptors": "Дескрипторы",
        "\\(item.descriptorCount)": "\\(item.descriptorCount)",
        "Target Extension": "Целевое расширение",
        "Format": "Формат",
        "App Container": "Контейнер приложения",
        "Descriptor Archive": "Архив дескрипторов",
        "Warning": "Предупреждение",
        "Contains SQLite database": "Содержит базу данных SQLite",
        "Photo crop": "Обрезка фото",
        "Move the photo to choose the part shown on your card. Use the Zoom slider to resize it.": "Переместите фото, чтобы выбрать нужную часть для карты. Используйте ползунок масштаба, чтобы изменить размер.",
        "Move photo left": "Сдвинуть фото влево",
        "Move photo right": "Сдвинуть фото вправо",
        "Move photo up": "Сдвинуть фото вверх",
        "Move photo down": "Сдвинуть фото вниз",
        "Drag to position. Pinch to zoom.": "Перетащите, чтобы задать позицию. Сведите пальцы для масштаба.",
        "Zoom": "Масштаб",
        "%lld percent": "процентов: %lld",
        "\\(editor.zoom, specifier: ": "\\(editor.zoom, specifier: ",
        "Reset": "Сбросить",
        "Adjust Photo": "Настроить фото",
        "Back": "Назад",
        "Use Photo": "Использовать фото",
        "init(coder:) has not been implemented": "init(coder:) не реализован",
        "Pairing": "Сопряжение",
        "Passcode": "Пароль",
        "Apply .passthm": "Применить .passthm",
        "Create Theme": "Создать тему",
        "Poster Slice": "Нарезка постера",
        "All Languages (Universal)": "Все языки (универсально)",
        "Ukrainian (uk)": "Украинский (uk)",
        "Russian (ru)": "Русский (ru)",
        "English (en)": "Английский (en)",
        "Other / Fallback": "Другой / резервный",
        "Spanish (es)": "Испанский (es)",
        "German (de)": "Немецкий (de)",
        "French (fr)": "Французский (fr)",
        "Polish (pl)": "Польский (pl)",
        "Italian (it)": "Итальянский (it)",
        "Portuguese (pt)": "Португальский (pt)",
        "Turkish (tr)": "Турецкий (tr)",
        "Japanese (ja)": "Японский (ja)",
        "Korean (ko)": "Корейский (ko)",
        "Chinese (zh)": "Китайский (zh)",
        "Arabic (ar)": "Арабский (ar)",
        "Hebrew (he)": "Иврит (he)",
        "Universal (Regular + Bold)": "Универсально (обычный + жирный)",
        "Bold Text Only (Fast)": "Только жирный текст (быстро)",
        "Regular Font Only (Fast)": "Только обычный шрифт (быстро)",
        "Selected pairing file is empty or could not be read.": "Выбранный файл сопряжения пуст или не читается.",
        "Pairing file loaded ✅ (%@)": "Файл сопряжения загружен ✅ (%@)",
        "Failed to save pairing file: %@": "Не удалось сохранить файл сопряжения: %@",
        "Active: %@ ✅": "Активно: %@ ✅",
        "Starting local host…": "Запуск локального хоста…",
        "Paired successfully! ✅": "Сопряжение выполнено! ✅",
        "Cancelled.": "Отменено.",
        "Pairing failed: %@": "Сопряжение не удалось: %@",
        "Pairing file deleted": "Файл сопряжения удалён",
        "Pairing file is required before scanning. Pair this iPhone or select a .plist first.": "Перед сканированием нужен файл сопряжения. Сначала сопрягите iPhone или выберите файл .plist.",
        "Open Apple Pay (double-click Side button) and tap your card…": "Откройте Apple Pay (дважды нажмите боковую кнопку) и приложите карту…",
        "Scanner stopped: %@": "Сканер остановлен: %@",
        "Card scanner error: %@": "Ошибка сканера карт: %@",
        "Scanning stopped. Total cards: %lld.": "Сканирование остановлено. Всего карт: %lld.",
        "Found card: %@%@": "Найдена карта: %@%@",
        "Skins successfully applied to %lld card(s)!\n\nImportant Notes:\n• Force-close the Wallet app from the App Switcher (or reboot) to refresh cached card art.\n• Apple Card uses dynamic Metal GPU rendering and cannot have custom static artwork applied.": "Скины успешно применены к картам: %lld!\n\nВажные заметки:\n• Принудительно закройте Wallet через переключатель приложений (или перезагрузите устройство), чтобы обновить кэш изображений карт.\n• Apple Card использует динамическую отрисовку через Metal GPU, и к ней нельзя применить своё статичное изображение.",
        "Failed to read .passthm — invalid or unsupported format.": "Не удалось прочитать .passthm — неверный или неподдерживаемый формат.",
        "No key images loaded.": "Изображения клавиш не загружены.",
        "Passcode theme successfully applied!\n\nLock your iPhone (or restart) to see your new passcode keypad.": "Тема пароля успешно применена!\n\nЗаблокируйте iPhone (или перезагрузите), чтобы увидеть новую клавиатуру пароля.",
        "Please configure at least one key before exporting.": "Настройте хотя бы одну клавишу перед экспортом.",
        "Failed to export theme: %@": "Не удалось экспортировать тему: %@",
        "Failed to import %@: %@": "Не удалось импортировать %@: %@",
        "No pairing file active. Pair your device first in the Pairing tab.": "Нет активного файла сопряжения. Сначала сопрягите устройство на вкладке «Сопряжение».",
        "Auto-detect failed: %@\nEnsure LocalDevVPN is connected and device is unlocked.": "Автоопределение не удалось: %@\nУбедитесь, что LocalDevVPN подключён, а устройство разблокировано.",
        "No wallpapers selected to flash.": "Не выбраны обои для прошивки.",
        "No pairing file active. Please pair your device first.": "Нет активного файла сопряжения. Сначала сопрягите устройство.",
        "PosterBoard container could not be found automatically. Ensure LocalDevVPN is connected and iPhone is unlocked.": "Не удалось автоматически найти контейнер PosterBoard. Убедитесь, что LocalDevVPN подключён, а iPhone разблокирован.",
        "Cancelled": "Отменено",
        "Broadcasting… open Settings to pair": "Трансляция… откройте Настройки для сопряжения",
        "Failed: empty pairing file": "Ошибка: пустой файл сопряжения",
        "Paired: %@ (%lldB)": "Сопряжено: %@ (%lld Б)",
        "Failed: %@": "Ошибка: %@",
        "Advertising — open Settings › Privacy & Security › Developer Mode": "Трансляция — откройте Настройки › Конфиденциальность и безопасность › Режим разработчика",
        "Enter PIN %@ in Settings › Privacy & Security › Developer Mode › Pair with AirCard-iOS": "Введите PIN %@ в Настройки › Конфиденциальность и безопасность › Режим разработчика › Сопряжение с AirCard-iOS",
        "Key %@": "Клавиша %@",
        "Wi-Fi": "Wi-Fi",
        "VPN": "VPN",
        "Quick restart": "Быстрый перезапуск интерфейса",
    ]
}
