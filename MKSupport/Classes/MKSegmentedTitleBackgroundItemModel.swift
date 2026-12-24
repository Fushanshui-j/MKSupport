//
//  MKSegmentedTitleBackgroundItemModel.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKSegmentedTitleBackgroundItemModel: JXSegmentedTitleItemModel {
    public var backgroundNormalColor: UIColor?
    public var backgroundSelectedColor: UIColor?
    var backgroundCurrentColor: UIColor?

    public var backgroundBorderNormalColor: UIColor?
    public var backgroundBorderSelectedColor: UIColor?
    var backgroundBorderCurrentColor: UIColor?

    public var backgroundBorderNormalWidth: CGFloat?
    public var backgroundBorderSelectedWidth: CGFloat?
    var backgroundBorderCurrentWidth: CGFloat?

    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 0
    public var backgroundWidthIncrement: CGFloat = 20
}
