//
//  MKPanGesScrollView.swift
//
//
//  Created by Fushanshui on 2025/10/17.
//

import UIKit
import JXPagingView
import JXSegmentedView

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

public class MKSegmentedListContainerScrollView: UIScrollView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: false) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKSegmentedListContainerCollectionView: UICollectionView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: false) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKPagingListContainerScrollView: UIScrollView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: true) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}

public class MKPagingListContainerCollectionView: UICollectionView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if mkShouldYieldPan(gestureRecognizer, atTrailingEdge: true) { return false }
        return super.gestureRecognizerShouldBegin(gestureRecognizer)
    }
}
