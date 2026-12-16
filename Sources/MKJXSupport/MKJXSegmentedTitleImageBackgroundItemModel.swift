//
//  MKJXSegmentedTitleImageBackgroundItemModel.swift
//
//
//  Created by Fushanshui on 2023/9/6.
//

import UIKit
import JXSegmentedView

public nonisolated class MKJXSegmentedTitleImageBackgroundItemModel: JXSegmentedTitleImageItemModel {
    public var backgroundNormalColor: UIColor?
    public var backgroundSelectedColor: UIColor?
    public var backgroundCornerRadius: CGFloat = 0
    public var backgroundHeight: CGFloat = 0
    public var backgroundWidthIncrement: CGFloat = 20
}
