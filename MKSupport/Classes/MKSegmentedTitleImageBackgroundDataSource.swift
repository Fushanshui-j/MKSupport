//
//  MKSegmentedTitleImageBackgroundDataSource.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKSegmentedTitleImageBackgroundDataSource: JXSegmentedTitleImageDataSource {
    public var isBackgroundTransitionEnabled = false
    public var backgroundNormalColors: [UIColor?]?
    public var backgroundSelectedColors: [UIColor?]?
    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 26
    public var backgroundWidthIncrement: CGFloat = 20

    public override func preferredItemModelInstance() -> JXSegmentedBaseItemModel {
        return MKSegmentedTitleImageBackgroundItemModel()
    }

    public override func preferredRefreshItemModel(_ itemModel: JXSegmentedBaseItemModel, at index: Int, selectedIndex: Int) {
        super.preferredRefreshItemModel(itemModel, at: index, selectedIndex: selectedIndex)

        guard let itemModel = itemModel as? MKSegmentedTitleImageBackgroundItemModel else {
            return
        }

        itemModel.backgroundNormalColor = backgroundNormalColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundSelectedColor = backgroundSelectedColors.flatMap { $0.indices.contains(index) ? $0[index] : nil }
        itemModel.backgroundCornerRadius = backgroundCornerRadius
        itemModel.backgroundHeight = backgroundHeight
        itemModel.backgroundWidthIncrement = backgroundWidthIncrement

        let selected = index == selectedIndex
        itemModel.backgroundCurrentColor = selected
            ? (itemModel.backgroundSelectedColor ?? itemModel.backgroundNormalColor)
            : itemModel.backgroundNormalColor
    }

    public override func refreshItemModel(
        _ segmentedView: JXSegmentedView,
        leftItemModel: JXSegmentedBaseItemModel,
        rightItemModel: JXSegmentedBaseItemModel,
        percent: CGFloat
    ) {
        super.refreshItemModel(segmentedView, leftItemModel: leftItemModel, rightItemModel: rightItemModel, percent: percent)

        guard isBackgroundTransitionEnabled, isItemTransitionEnabled,
              let leftModel = leftItemModel as? MKSegmentedTitleImageBackgroundItemModel,
              let rightModel = rightItemModel as? MKSegmentedTitleImageBackgroundItemModel else {
            return
        }

        leftModel.backgroundCurrentColor = interpolate(leftModel.backgroundSelectedColor, leftModel.backgroundNormalColor, percent)
        rightModel.backgroundCurrentColor = interpolate(rightModel.backgroundNormalColor, rightModel.backgroundSelectedColor, percent)
    }

    public override func refreshItemModel(
        _ segmentedView: JXSegmentedView,
        currentSelectedItemModel: JXSegmentedBaseItemModel,
        willSelectedItemModel: JXSegmentedBaseItemModel,
        selectedType: JXSegmentedViewItemSelectedType
    ) {
        super.refreshItemModel(segmentedView, currentSelectedItemModel: currentSelectedItemModel, willSelectedItemModel: willSelectedItemModel, selectedType: selectedType)

        guard let currentModel = currentSelectedItemModel as? MKSegmentedTitleImageBackgroundItemModel,
              let willModel = willSelectedItemModel as? MKSegmentedTitleImageBackgroundItemModel else {
            return
        }

        currentModel.backgroundCurrentColor = currentModel.backgroundNormalColor
        willModel.backgroundCurrentColor = willModel.backgroundSelectedColor ?? willModel.backgroundNormalColor
    }

    private func interpolate(_ from: UIColor?, _ to: UIColor?, _ percent: CGFloat) -> UIColor? {
        guard from != nil || to != nil else { return nil }
        return JXSegmentedViewTool.interpolateThemeColor(from: from ?? .clear, to: to ?? .clear, percent: percent)
    }

    // MARK: - JXSegmentedViewDataSource
    public override func registerCellClass(in segmentedView: JXSegmentedView) {
        MainActor.assumeIsolated {
            segmentedView.collectionView.register(MKSegmentedTitleImageBackgroundCell.self, forCellWithReuseIdentifier: "MKSegmentedTitleImageBackgroundCell")
        }
    }

    public override func segmentedView(_ segmentedView: JXSegmentedView, cellForItemAt index: Int) -> JXSegmentedBaseCell {
        // 告诉编译器“我保证当前在主 Actor 上”，安全调用 UI 方法
        return MainActor.assumeIsolated {
            let cell = segmentedView.dequeueReusableCell(withReuseIdentifier: "MKSegmentedTitleImageBackgroundCell", at: index)
            return cell
        }

    }
}
