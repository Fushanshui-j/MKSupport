//  MKJXSupportExample.swift
//  Created by Fushanshui

import SwiftUI
import UIKit
import MKJXSupport
import JXSegmentedView

@main
struct MKJXSupportExample: App {
    var body: some Scene {
        WindowGroup { MKDemoView() }
    }
}

struct MKDemoView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("MKJXSupport").font(.headline)
            MKControl().frame(width: 250, height: 64)
        }
    }
}

struct MKControl: UIViewRepresentable {
    final class MKCoordinator { var source: MKJXSegmentedTitleBackgroundDataSource? }
    func makeCoordinator() -> MKCoordinator { MKCoordinator() }
    func makeUIView(context: Context) -> UIView {
        let dataSource = MKJXSegmentedTitleBackgroundDataSource()
        dataSource.titles = ["推荐", "关注", "收藏"]
        dataSource.backgroundCornerRadius = 13
        dataSource.backgroundSelectedColors = Array(repeating: .systemTeal, count: 3)
        dataSource.titleSelectedColor = .white
        dataSource.titleNormalColor = .label
        let segmented = JXSegmentedView()
        segmented.dataSource = dataSource
        context.coordinator.source = dataSource
        return segmented
    }
    func updateUIView(_ uiView: UIView, context: Context) {}
}
