//
//  MKSegmentedTitleImageBackgroundItemModel.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKSegmentedTitleImageBackgroundItemModel: JXSegmentedTitleImageItemModel {
    public var backgroundNormalColor: UIColor = .clear
    public var backgroundSelectedColor: UIColor = .clear
    var backgroundCurrentColor: UIColor = .clear
    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 0
    public var backgroundWidthIncrement: CGFloat = 20
}
