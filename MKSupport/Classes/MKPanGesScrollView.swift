//
//  MKPanGesScrollView.swift
//
//
//  Created by Fushanshui on 2025/10/17.
//

import UIKit
import JXPagingView
import JXSegmentedView

/// 开启后，末页继续向左拖动时让外层分页接管。首页右滑和屏幕边缘返回保持原策略。
@MainActor public protocol MKPagingGestureConfigurable: AnyObject {
    var isCategoryNestPagingEnabled: Bool { get set }
}

private extension UIScrollView {
    /// 只让出水平拖动。按实际 inset 和一个物理像素的容差判断边界，兼容回弹。
    func mkShouldYieldPan(_ gesture: UIGestureRecognizer, atTrailingEdge: Bool) -> Bool {
        guard gesture === panGestureRecognizer, let window else { return false }
        let pan = panGestureRecognizer
        let translation = pan.translation(in: window)
        let delta = translation == .zero ? pan.velocity(in: window) : translation
        guard abs(delta.x) > abs(delta.y) else { return false }

        let tolerance = 1 / max(1, traitCollection.displayScale)
        let left = -adjustedContentInset.left
        if delta.x > 0 {
            let startX = pan.location(in: window).x - translation.x
            return startX < window.bounds.minX + 30 || contentOffset.x <= left + tolerance
        }
        let right = max(left, contentSize.width - bounds.width + adjustedContentInset.right)
        return atTrailingEdge && contentOffset.x >= right - tolerance
    }
}

public class MKSegmentedListContainerScrollView: UIScrollView, MKPagingGestureConfigurable {
    public var isCategoryNestPagingEnabled = false

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: isCategoryNestPagingEnabled) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKSegmentedListContainerCollectionView: UICollectionView, MKPagingGestureConfigurable {
    public var isCategoryNestPagingEnabled = false

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: isCategoryNestPagingEnabled) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKPagingListContainerScrollView: UIScrollView, MKPagingGestureConfigurable {
    public var isCategoryNestPagingEnabled = true

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: isCategoryNestPagingEnabled) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKPagingListContainerCollectionView: UICollectionView, MKPagingGestureConfigurable {
    public var isCategoryNestPagingEnabled = true

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: isCategoryNestPagingEnabled) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}
