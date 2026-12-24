//
//  MKSegmentedTitleBackgroundDataSource.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKSegmentedTitleBackgroundDataSource: JXSegmentedTitleDataSource {
    public var isBackgroundTransitionEnabled = false
    
    public var backgroundNormalColor: UIColor = .clear
    public var backgroundSelectedColor: UIColor = .clear

    public var backgroundBorderNormalColor: UIColor = .clear
    public var backgroundBorderSelectedColor: UIColor = .clear

    public var backgroundBorderNormalWidth: CGFloat = 0
    public var backgroundBorderSelectedWidth: CGFloat = 0

    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 26
    public var backgroundWidthIncrement: CGFloat = 20

    public override func preferredItemModelInstance() -> JXSegmentedBaseItemModel {
        return MKSegmentedTitleBackgroundItemModel()
    }

    public override func preferredRefreshItemModel(_ itemModel: JXSegmentedBaseItemModel, at index: Int, selectedIndex: Int) {
        super.preferredRefreshItemModel(itemModel, at: index, selectedIndex: selectedIndex)

        guard let itemModel = itemModel as? MKSegmentedTitleBackgroundItemModel else {
            return
        }

        itemModel.backgroundNormalColor = backgroundNormalColor
        itemModel.backgroundSelectedColor = backgroundSelectedColor

        itemModel.backgroundBorderNormalColor = backgroundBorderNormalColor
        itemModel.backgroundBorderSelectedColor = backgroundBorderSelectedColor

        itemModel.backgroundBorderNormalWidth = backgroundBorderNormalWidth
        itemModel.backgroundBorderSelectedWidth = backgroundBorderSelectedWidth

        itemModel.backgroundCornerRadius = backgroundCornerRadius
        itemModel.backgroundHeight = backgroundHeight
        itemModel.backgroundWidthIncrement = backgroundWidthIncrement

        let selected = index == selectedIndex
        itemModel.backgroundCurrentColor = selected ? itemModel.backgroundSelectedColor : itemModel.backgroundNormalColor
        itemModel.backgroundBorderCurrentColor = selected ? itemModel.backgroundBorderSelectedColor : itemModel.backgroundBorderNormalColor
        itemModel.backgroundBorderCurrentWidth = selected
            ? (itemModel.backgroundBorderSelectedWidth ?? itemModel.backgroundBorderNormalWidth)
            : itemModel.backgroundBorderNormalWidth
    }

    public override func refreshItemModel(
        _ segmentedView: JXSegmentedView,
        leftItemModel: JXSegmentedBaseItemModel,
        rightItemModel: JXSegmentedBaseItemModel,
        percent: CGFloat
    ) {
        super.refreshItemModel(segmentedView, leftItemModel: leftItemModel, rightItemModel: rightItemModel, percent: percent)

        guard isBackgroundTransitionEnabled, isItemTransitionEnabled,
              let leftModel = leftItemModel as? MKSegmentedTitleBackgroundItemModel,
              let rightModel = rightItemModel as? MKSegmentedTitleBackgroundItemModel else {
            return
        }

        leftModel.backgroundCurrentColor = interpolate(leftModel.backgroundSelectedColor, leftModel.backgroundNormalColor, percent)
        rightModel.backgroundCurrentColor = interpolate(rightModel.backgroundNormalColor, rightModel.backgroundSelectedColor, percent)

        leftModel.backgroundBorderCurrentColor = interpolate(leftModel.backgroundBorderSelectedColor, leftModel.backgroundBorderNormalColor, percent)
        rightModel.backgroundBorderCurrentColor = interpolate(rightModel.backgroundBorderNormalColor, rightModel.backgroundBorderSelectedColor, percent)

        leftModel.backgroundBorderCurrentWidth = interpolate(leftModel.backgroundBorderSelectedWidth, leftModel.backgroundBorderNormalWidth, percent)
        rightModel.backgroundBorderCurrentWidth = interpolate(rightModel.backgroundBorderNormalWidth, rightModel.backgroundBorderSelectedWidth, percent)
    }

    public override func refreshItemModel(
        _ segmentedView: JXSegmentedView,
        currentSelectedItemModel: JXSegmentedBaseItemModel,
        willSelectedItemModel: JXSegmentedBaseItemModel,
        selectedType: JXSegmentedViewItemSelectedType
    ) {
        super.refreshItemModel(segmentedView, currentSelectedItemModel: currentSelectedItemModel, willSelectedItemModel: willSelectedItemModel, selectedType: selectedType)

        guard let currentModel = currentSelectedItemModel as? MKSegmentedTitleBackgroundItemModel,
              let willModel = willSelectedItemModel as? MKSegmentedTitleBackgroundItemModel else {
            return
        }

        currentModel.backgroundCurrentColor = currentModel.backgroundNormalColor
        willModel.backgroundCurrentColor = willModel.backgroundSelectedColor
        currentModel.backgroundBorderCurrentColor = currentModel.backgroundBorderNormalColor
        willModel.backgroundBorderCurrentColor = willModel.backgroundBorderSelectedColor
        currentModel.backgroundBorderCurrentWidth = currentModel.backgroundBorderNormalWidth
        willModel.backgroundBorderCurrentWidth = willModel.backgroundBorderSelectedWidth ?? willModel.backgroundBorderNormalWidth
    }

    private func interpolate(_ from: UIColor, _ to: UIColor, _ percent: CGFloat) -> UIColor {
        JXSegmentedViewTool.interpolateThemeColor(from: from, to: to, percent: percent)
    }

    private func interpolate(_ from: CGFloat?, _ to: CGFloat?, _ percent: CGFloat) -> CGFloat? {
        guard from != nil || to != nil else { return nil }
        return JXSegmentedViewTool.interpolate(from: from ?? 0, to: to ?? 0, percent: percent)
    }

    // MARK: - JXSegmentedViewDataSource

    public override func registerCellClass(in segmentedView: JXSegmentedView) {
        MainActor.assumeIsolated {
            segmentedView.collectionView.register(MKSegmentedTitleBackgroundCell.self, forCellWithReuseIdentifier: "MKSegmentedTitleBackgroundCell")
        }
    }

    public override func segmentedView(_ segmentedView: JXSegmentedView, cellForItemAt index: Int) -> JXSegmentedBaseCell {
        // 告诉编译器“我保证当前在主 Actor 上”，安全调用 UI 方法
        return MainActor.assumeIsolated {
            let cell = segmentedView.dequeueReusableCell(withReuseIdentifier: "MKSegmentedTitleBackgroundCell", at: index)
            return cell
        }
    }

}
