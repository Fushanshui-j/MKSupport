//
//  MKJXPanGesScrollView.swift
//
//
//  Created by Fushanshui on 2025/10/17.
//

import UIKit
import JXPagingView
import JXSegmentedView

// MARK: - 提供给 JXSegmentedView 使用的滚动视图，处理手势返回问题
public class MKJXSegmentedListContainerScrollView: UIScrollView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if gestureRecognizer === panGestureRecognizer {
            guard let panGesture = gestureRecognizer as? UIPanGestureRecognizer,
                  let window = self.window
            else {
                return true
            }

            let translation = panGesture.translation(in: window)
            let location = panGesture.location(in: window)

            //判断是否是扣边右滑
            let isEdgeSwipe = translation.x > 0 && location.x < 30
            if isEdgeSwipe {
                // 让 ScrollView 手势失败，触发返回手势
                return false
            }

            //只有在最左边且是右滑时，才让返回手势优先
            let shouldTriggerPopGesture = translation.x > 0 && self.contentOffset.x <= 0
            if shouldTriggerPopGesture {
                // 此时让 ScrollView 手势失败，系统会自动触发返回手势
                return false
            }
        }

        // 其他情况：正常滚动
        return true
    }
}

public class MKJXSegmentedListContainerCollectionView: UICollectionView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if gestureRecognizer === panGestureRecognizer {
            guard let panGesture = gestureRecognizer as? UIPanGestureRecognizer,
                  let window = self.window
            else {
                return true
            }

            let translation = panGesture.translation(in: window)
            let location = panGesture.location(in: window)

            //判断是否是扣边右滑
            let isEdgeSwipe = translation.x > 0 && location.x < 30
            if isEdgeSwipe {
                // 让 ScrollView 手势失败，触发返回手势
                return false
            }

            //只有在最左边且是右滑时，才让返回手势优先
            let shouldTriggerPopGesture = translation.x > 0 && self.contentOffset.x <= 0
            if shouldTriggerPopGesture {
                // 此时让 ScrollView 手势失败，系统会自动触发返回手势
                return false
            }
        }

        // 其他情况：正常滚动
        return true
    }
}

// MARK: - 提供给 JXPagingView 使用的滚动视图，处理手势返回问题
public class MKJXPagingListContainerScrollView: UIScrollView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if gestureRecognizer === panGestureRecognizer {

            guard let panGesture = gestureRecognizer as? UIPanGestureRecognizer,
                  let view = panGesture.view,
                  let window = self.window
            else {
                return true
            }

            let velocityX = panGesture.velocity(in: view).x
            if velocityX > 0 {
                //当前在第一个页面，且往左滑动，就放弃该手势响应，让外层接收，达到多个PagingView左右切换效果
                if contentOffset.x == 0 {
                    return false
                }
            } else if velocityX < 0 {
                //当前在最后一个页面，且往右滑动，就放弃该手势响应，让外层接收，达到多个PagingView左右切换效果
                if contentOffset.x + bounds.size.width == contentSize.width {
                    return false
                }
            }

            let translation = panGesture.translation(in: window)
            let location = panGesture.location(in: window)
            //判断是否是扣边右滑
            let isEdgeSwipe = translation.x > 0 && location.x < 30
            if isEdgeSwipe {
                // 放弃该手势响应，让外层接收，达到触发返回手势
                return false
            }

            //只有在最左边且是右滑时，才让返回手势优先
            let shouldTriggerPopGesture = translation.x > 0 && self.contentOffset.x <= 0
            if shouldTriggerPopGesture {
                // 放弃该手势响应，让外层接收，达到触发返回手势
                return false
            }
        }
        return true
    }
}

public class MKJXPagingListContainerCollectionView: UICollectionView {
    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        if gestureRecognizer === panGestureRecognizer {

            guard let panGesture = gestureRecognizer as? UIPanGestureRecognizer,
                  let view = panGesture.view,
                  let window = self.window
            else {
                return true
            }

            let velocityX = panGesture.velocity(in: view).x
            if velocityX > 0 {
                //当前在第一个页面，且往左滑动，就放弃该手势响应，让外层接收，达到多个PagingView左右切换效果
                if contentOffset.x == 0 {
                    return false
                }
            } else if velocityX < 0 {
                //当前在最后一个页面，且往右滑动，就放弃该手势响应，让外层接收，达到多个PagingView左右切换效果
                if contentOffset.x + bounds.size.width == contentSize.width {
                    return false
                }
            }

            let translation = panGesture.translation(in: window)
            let location = panGesture.location(in: window)
            //判断是否是扣边右滑
            let isEdgeSwipe = translation.x > 0 && location.x < 30
            if isEdgeSwipe {
                // 放弃该手势响应，让外层接收，达到触发返回手势
                return false
            }

            //只有在最左边且是右滑时，才让返回手势优先
            let shouldTriggerPopGesture = translation.x > 0 && self.contentOffset.x <= 0
            if shouldTriggerPopGesture {
                // 放弃该手势响应，让外层接收，达到触发返回手势
                return false
            }
        }
        return true
    }
}
