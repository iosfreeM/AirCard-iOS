//
//  LogView.swift
//  mond
//
//  Created by ruter on 28.07.26.
//

import SwiftUI
import PartyUI

struct LogView: View {
    @State private var log = "No log output available."

    var body: some View {
        GeometryReader { _ in
            ScrollViewReader { proxy in
                ScrollView(showsIndicators: false) {
                    Text(log)
                        .font(.system(size: 10, design: .monospaced))
                        .multilineTextAlignment(.leading)
                        .padding(.top)

                    Spacer()
                        .id(0)
                }
                .contextMenu {
                    Button {
                        UIPasteboard.general.string = log
                    } label: {
                        Label("Copy Output", systemImage: "doc.on.doc")
                    }
                }
            }
        }
    }
}

