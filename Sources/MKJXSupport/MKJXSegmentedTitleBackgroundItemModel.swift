//
//  MKJXSegmentedTitleBackgroundItemModel.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKJXSegmentedTitleBackgroundItemModel: JXSegmentedTitleItemModel {
    public var backgroundNormalColor: UIColor?
    public var backgroundSelectedColor: UIColor?

    public var backgroundBorderNormalColor: UIColor?
    public var backgroundBorderSelectedColor: UIColor?

    public var backgroundBorderNormalWidth: CGFloat?
    public var backgroundBorderSelectedWidth: CGFloat?

    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 0
    public var backgroundWidthIncrement: CGFloat = 20
}
