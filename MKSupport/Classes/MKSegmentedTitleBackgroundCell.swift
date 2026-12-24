//
//  MKSegmentedTitleBackgroundCell.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public class MKSegmentedTitleBackgroundCell: JXSegmentedTitleCell {
    private let backgroundColorView = UIView()
    private var borderColor: UIColor = .clear

    public override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        if traitCollection.hasDifferentColorAppearance(comparedTo: previousTraitCollection) {
            backgroundColorView.layer.borderColor = borderColor.resolvedColor(with: traitCollection).cgColor
        }
    }

    public override func commonInit() {
        super.commonInit()

        contentView.insertSubview(backgroundColorView, at: 0)
    }

    public override func layoutSubviews() {
        super.layoutSubviews()

        guard let myItemModel = itemModel as? MKSegmentedTitleBackgroundItemModel else {
            return
        }

        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)
    }

    public override func reloadData(itemModel: JXSegmentedBaseItemModel, selectedType: JXSegmentedViewItemSelectedType) {
        super.reloadData(itemModel: itemModel, selectedType: selectedType )

        guard let myItemModel = itemModel as? MKSegmentedTitleBackgroundItemModel else {
            return
        }

        backgroundColorView.backgroundColor = myItemModel.backgroundCurrentColor

        borderColor = myItemModel.backgroundBorderCurrentColor
        backgroundColorView.layer.borderColor = borderColor.resolvedColor(with: traitCollection).cgColor
        backgroundColorView.layer.borderWidth = myItemModel.backgroundBorderCurrentWidth ?? 0

        backgroundColorView.layer.cornerRadius = myItemModel.backgroundCornerRadius
        backgroundColorView.layer.masksToBounds = true
        backgroundColorView.frame = CGRect(x: -myItemModel.backgroundWidthIncrement, y: (contentView.bounds.height - myItemModel.backgroundHeight) / 2, width: contentView.bounds.width + myItemModel.backgroundWidthIncrement * 2, height: myItemModel.backgroundHeight)

        setNeedsLayout()
    }
}
