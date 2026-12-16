//
//  MKJXSegmentedTitleImageBackgroundDataSource.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKJXSegmentedTitleImageBackgroundDataSource: JXSegmentedTitleImageDataSource {
    public var backgroundNormalColors: [UIColor?]?
    public var backgroundSelectedColors: [UIColor?]?
    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 26
    public var backgroundWidthIncrement: CGFloat = 20

    public override func preferredItemModelInstance() -> JXSegmentedBaseItemModel {
        return MKJXSegmentedTitleImageBackgroundItemModel()
    }

    public override func preferredRefreshItemModel(_ itemModel: JXSegmentedBaseItemModel, at index: Int, selectedIndex: Int) {
        super.preferredRefreshItemModel(itemModel, at: index, selectedIndex: selectedIndex)

        guard let itemModel = itemModel as? MKJXSegmentedTitleImageBackgroundItemModel else {
            return
        }

        itemModel.backgroundNormalColor = backgroundNormalColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundSelectedColor = backgroundSelectedColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundCornerRadius = backgroundCornerRadius
        itemModel.backgroundHeight = backgroundHeight
        itemModel.backgroundWidthIncrement = backgroundWidthIncrement
    }

    // MARK: - JXSegmentedViewDataSource
    public override func registerCellClass(in segmentedView: JXSegmentedView) {
        MainActor.assumeIsolated {
            segmentedView.collectionView.register(MKJXSegmentedTitleImageBackgroundCell.self, forCellWithReuseIdentifier: "MKJXSegmentedTitleImageBackgroundCell")
        }
    }

    public override func segmentedView(_ segmentedView: JXSegmentedView, cellForItemAt index: Int) -> JXSegmentedBaseCell {
        // 告诉编译器“我保证当前在主 Actor 上”，安全调用 UI 方法
        return MainActor.assumeIsolated {
            let cell = segmentedView.dequeueReusableCell(withReuseIdentifier: "MKJXSegmentedTitleImageBackgroundCell", at: index)
            return cell
        }

    }
}
