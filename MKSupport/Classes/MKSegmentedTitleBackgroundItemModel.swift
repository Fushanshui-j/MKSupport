//
//  MKSegmentedTitleBackgroundItemModel.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKSegmentedTitleBackgroundItemModel: JXSegmentedTitleItemModel {
    public var backgroundNormalColor: UIColor = .clear
    public var backgroundSelectedColor: UIColor = .clear
    var backgroundCurrentColor: UIColor = .clear

    public var backgroundBorderNormalColor: UIColor = .clear
    public var backgroundBorderSelectedColor: UIColor = .clear
    var backgroundBorderCurrentColor: UIColor = .clear

    public var backgroundBorderNormalWidth: CGFloat?
    public var backgroundBorderSelectedWidth: CGFloat?
    var backgroundBorderCurrentWidth: CGFloat?

    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 0
    public var backgroundWidthIncrement: CGFloat = 20
}
