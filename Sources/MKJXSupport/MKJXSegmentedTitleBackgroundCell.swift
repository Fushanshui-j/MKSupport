//
//  MKJXSegmentedTitleBackgroundCell.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public class MKJXSegmentedTitleBackgroundCell: JXSegmentedTitleCell {
    private let backgroundColorView = UIView()

    public override func commonInit() {
        super.commonInit()

        contentView.insertSubview(backgroundColorView, at: 0)
    }

    public override func layoutSubviews() {
        super.layoutSubviews()

        guard let myItemModel = itemModel as? MKJXSegmentedTitleBackgroundItemModel else {
            return
        }

        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)
    }

    public override func reloadData(itemModel: JXSegmentedBaseItemModel, selectedType: JXSegmentedViewItemSelectedType) {
        super.reloadData(itemModel: itemModel, selectedType: selectedType )

        guard let myItemModel = itemModel as? MKJXSegmentedTitleBackgroundItemModel else {
            return
        }

        var backgroundColor = myItemModel.backgroundNormalColor
        if myItemModel.isSelected && myItemModel.backgroundSelectedColor != nil {
            backgroundColor = myItemModel.backgroundSelectedColor
        }
        backgroundColorView.backgroundColor = backgroundColor

        var backgroundBorderColor = myItemModel.backgroundBorderNormalColor
        if myItemModel.isSelected && myItemModel.backgroundBorderSelectedColor != nil {
            backgroundBorderColor = myItemModel.backgroundBorderSelectedColor
        }
        backgroundColorView.layer.borderColor = backgroundBorderColor?.cgColor

        var backgroundBorderWidth = myItemModel.backgroundBorderNormalWidth
        if myItemModel.isSelected && myItemModel.backgroundBorderSelectedWidth != nil {
            backgroundBorderWidth = myItemModel.backgroundBorderSelectedWidth
        }
        backgroundColorView.layer.borderWidth = backgroundBorderWidth ?? 0

        backgroundColorView.layer.cornerRadius = myItemModel.backgroundCornerRadius
        backgroundColorView.layer.masksToBounds = true
        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)

        setNeedsLayout()
    }
}
