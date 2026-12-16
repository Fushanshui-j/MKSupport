//
//  MKJXSegmentedTitleBackgroundDataSource.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKJXSegmentedTitleBackgroundDataSource: JXSegmentedTitleDataSource {
    public var backgroundNormalColors: [UIColor?]?
    public var backgroundSelectedColors: [UIColor?]?

    public var backgroundBorderNormalColors: [UIColor?]?
    public var backgroundBorderSelectedColors: [UIColor?]?

    public var backgroundBorderNormalWidths: [CGFloat?]?
    public var backgroundBorderSelectedWidths: [CGFloat?]?

    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 26
    public var backgroundWidthIncrement: CGFloat = 20

    public override func preferredItemModelInstance() -> JXSegmentedBaseItemModel {
        return MKJXSegmentedTitleBackgroundItemModel()
    }

    public override func preferredRefreshItemModel(_ itemModel: JXSegmentedBaseItemModel, at index: Int, selectedIndex: Int) {
        super.preferredRefreshItemModel(itemModel, at: index, selectedIndex: selectedIndex)

        guard let itemModel = itemModel as? MKJXSegmentedTitleBackgroundItemModel else {
            return
        }

        itemModel.backgroundNormalColor = backgroundNormalColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundSelectedColor = backgroundSelectedColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }

        itemModel.backgroundBorderNormalColor = backgroundBorderNormalColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundBorderSelectedColor = backgroundBorderSelectedColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }

        itemModel.backgroundBorderNormalWidth = backgroundBorderNormalWidths.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundBorderSelectedWidth = backgroundBorderSelectedWidths.flatMap { $0.indices.contains(index) ? $0[index] : nil }

        itemModel.backgroundCornerRadius = backgroundCornerRadius
        itemModel.backgroundHeight = backgroundHeight
        itemModel.backgroundWidthIncrement = backgroundWidthIncrement

    }

    // MARK: - JXSegmentedViewDataSource

    public override func registerCellClass(in segmentedView: JXSegmentedView) {
        MainActor.assumeIsolated {
            segmentedView.collectionView.register(MKJXSegmentedTitleBackgroundCell.self, forCellWithReuseIdentifier: "MKJXSegmentedTitleBackgroundCell")
        }
    }

    public override func segmentedView(_ segmentedView: JXSegmentedView, cellForItemAt index: Int) -> JXSegmentedBaseCell {
        // 告诉编译器“我保证当前在主 Actor 上”，安全调用 UI 方法
        return MainActor.assumeIsolated {
            let cell = segmentedView.dequeueReusableCell(withReuseIdentifier: "MKJXSegmentedTitleBackgroundCell", at: index)
            return cell
        }
    }

}
