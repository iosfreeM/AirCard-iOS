//
//  MondCore.swift
//  AirCard-iOS — embedded "mond" module
//
//  Originally mond.swift from the standalone mond app. mond is no longer
//  its own @main App: AirCard-iOS is the single app entry point, and this
//  file turns mond's old App.init()/body into a bootstrap + root view that
//  the AirCard hub presents full-screen, like opening a second app.
//

import SwiftUI
import PartyUI
import UniformTypeIdentifiers

var pipe = Pipe()
var sema = DispatchSemaphore(value: 0)
var fm = FileManager.default

var path: String {
    let url = FileManager.default
        .urls(for: .documentDirectory, in: .userDomainMask)[0]
        .appendingPathComponent("test.txt")

    if !FileManager.default.fileExists(atPath: url.path) {
        FileManager.default.createFile(atPath: url.path, contents: Data())
    }

    return url.path
}

func getAppGroup() -> String {
    if let task = SecTaskCreateFromSelf(nil), let groups = SecTaskCopyValueForEntitlement(task, "com.apple.security.application-groups" as CFString, nil) {
        return (groups as? [String])?.first ?? "group.com.roooot.mondapp"
    }
    return "group.com.roooot.mondapp"
}

/// Runs once, the first time the person opens the Mond section — not at
/// AirCard launch, so AirCard-only use stays exactly as it was before.
enum MondBootstrap {
    private static var didRun = false

    static func runOnce() {
        guard !didRun else { return }
        didRun = true

        if !is_debugged() {
            setvbuf(stdout, nil, _IONBF, 0)
            dup2(pipe.fileHandleForWriting.fileDescriptor, STDOUT_FILENO)
        }

        UserDefaults.standard.register(defaults: [
            "method": "worse_query",
            "atomic_write": true
        ])
        if UserDefaults.standard.bool(forKey: "ka_on") {
            keep_alive()
        }

        // thanks lunginspector
        let fix = class_getInstanceMethod(UIDocumentPickerViewController.self, #selector(UIDocumentPickerViewController.fix_init(forOpeningContentTypes:asCopy:)))!
        let og = class_getInstanceMethod(UIDocumentPickerViewController.self, #selector(UIDocumentPickerViewController.init(forOpeningContentTypes:asCopy:)))!
        method_exchangeImplementations(og, fix)
    }
}

/// What used to be mond's WindowGroup content. The AirCard hub presents
/// this full-screen from a "Mond" tile, so it behaves like a second app
/// living inside the same IPA.
struct MondRootView: View {
    @StateObject private var state = AppState.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        MondHomeView(onClose: { dismiss() })
            .environmentObject(state)
            .onOpenURL { url in
                guard is_pb_archive(url) else {
                    print("(mond) ignoring unsupported URL: \(url.lastPathComponent)")
                    return
                }
                state.append_poster_file(url)
            }
            .onAppear {
                MondBootstrap.runOnce()

                if !is_supported() {
                    Alertinator.shared.alert(title: "Not supported!", body: "Your iOS version may not be supported by mond.\nMond only supports iOS 26.0 - 26.7.2 / 27.2.")
                }

                worse_query_group = getAppGroup()
                print("(wq) Using app group: \(worse_query_group)")
                grant_all(state: state)
            }
            .overlay {
                if state.show_respring {
                    RespringView()
                        .brightness(-1.0)
                        .ignoresSafeArea()
                        .onAppear {
                            print("(respring) respringing now...")
                        }
                }
            }
    }
}

extension UIDocumentPickerViewController {
    @objc func fix_init(forOpeningContentTypes contentTypes: [UTType], asCopy: Bool) -> UIDocumentPickerViewController {
        return fix_init(forOpeningContentTypes: contentTypes, asCopy: true)
    }
}
