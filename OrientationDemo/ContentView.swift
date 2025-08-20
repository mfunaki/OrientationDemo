//
//  ContentView.swift
//  OrientationDemo
//
//  Created by Masahiko Funaki on 2025/08/20.
//

import SwiftUI
import UIKit

struct ContentView: View {
    // 90° ずつ回す順序（右回り）
    @State private var orientations: [UIInterfaceOrientation] = [
        .landscapeRight, .portrait, .landscapeLeft, .portraitUpsideDown
    ]
    @State private var index = 0

    var body: some View {
        VStack(spacing: 24) {
            // 横向きであることが分かる大きな表示
            Text("Hello, World!")
                .font(.system(size: 48, weight: .bold))
                .multilineTextAlignment(.center)

            // 現在の向きを表示（テストの検証用）
            Text(currentOrientationLabel)
                .font(.title2)

            Button {
                index = (index + 1) % orientations.count
                OrientationManager.shared.set(orientations[index])
            } label: {
                Text("Rotate 90°")
                    .font(.title2)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
            }
            .accessibilityIdentifier("rotateButton") // mabl から探しやすく
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())
        .padding()
        .onAppear {
            // 起動時に横向き（Landscape Right）へ
            index = 0
            OrientationManager.shared.set(orientations[index])
        }
    }

    private var currentOrientationLabel: String {
        switch orientations[index] {
        case .portrait:            return "Portrait"
        case .portraitUpsideDown:  return "Portrait Upside Down"
        case .landscapeLeft:       return "Landscape Left"
        case .landscapeRight:      return "Landscape Right"
        default:                   return ""
        }
    }
}
