//
//  MKJXSegmentedTitleImageBackgroundCell.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public class MKJXSegmentedTitleImageBackgroundCell: JXSegmentedTitleImageCell {
    private let backgroundColorView = UIView()

    public override func commonInit() {
        super.commonInit()

        contentView.insertSubview(backgroundColorView, at: 0)
    }

    public override func layoutSubviews() {
        super.layoutSubviews()

        guard let myItemModel = itemModel as? MKJXSegmentedTitleImageBackgroundItemModel else {
            return
        }

        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)
    }

    public override func reloadData(itemModel: JXSegmentedBaseItemModel, selectedType: JXSegmentedViewItemSelectedType) {
        super.reloadData(itemModel: itemModel, selectedType: selectedType )

        guard let myItemModel = itemModel as? MKJXSegmentedTitleImageBackgroundItemModel else {
            return
        }

        var backgroundNormalColor = myItemModel.backgroundNormalColor
        if myItemModel.isSelected && myItemModel.backgroundSelectedColor != nil {
            backgroundNormalColor = myItemModel.backgroundSelectedColor
        }
        backgroundColorView.backgroundColor = backgroundNormalColor
        backgroundColorView.layer.cornerRadius = myItemModel.backgroundCornerRadius
        backgroundColorView.layer.masksToBounds = true
        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)

        setNeedsLayout()
    }
}
