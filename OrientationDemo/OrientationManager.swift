//
//  OrientationManager.swift
//  OrientationDemo
//
//  Created by Masahiko Funaki on 2025/08/20.
//
import UIKit

final class OrientationManager {
    static let shared = OrientationManager()
    private init() {}

    func set(_ orientation: UIInterfaceOrientation) {
        // いちばん手前の UIWindowScene を取得
        guard let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first else { return }

        if #available(iOS 16.0, *) {
            // iOS 16+ 正式API: requestGeometryUpdate でインターフェイス向きを要求
            let mask: UIInterfaceOrientationMask = {
                switch orientation {
                case .portrait: return .portrait
                case .portraitUpsideDown: return .portraitUpsideDown
                case .landscapeLeft: return .landscapeLeft
                case .landscapeRight: return .landscapeRight
                default: return .all
                }
            }()
            scene.requestGeometryUpdate(.iOS(interfaceOrientations: mask)) { error in
                print("Orientation error: \(error)")
            }
        } else {
            // iOS 15 以前向けのフォールバック（デモ用途）
            UIDevice.current.setValue(orientation.rawValue, forKey: "orientation")
            UINavigationController.attemptRotationToDeviceOrientation()
        }
    }
}
