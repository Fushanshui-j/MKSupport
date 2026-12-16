//
//  MKJXPagingViewListViewable.swift
//
//
//  Created by Fushanshui on 2024/1/19.
//

import UIKit
import JXPagingView
import JXSegmentedView

// 使 JXPagingView 的 JXPagingListContainerView 遵守 JXSegmentedViewListContainer，JXPagingView demo 中就是这么使用的。应该是在给 JXSegmentedView 设置 listContainer 的时候，保证语法正确。
extension JXPagingListContainerView: @MainActor @retroactive JXSegmentedViewListContainer {}

// 使用 JXPagingView， 如果 UIViewController 遵守 JXPagingViewListViewDelegate，需要默认实现 listViewDidScrollCallback 和 listView 方法，避免每次都重复写。
@MainActor private var listControllerViewDidScrollKey: Void?
@MainActor extension JXPagingViewListViewDelegate where Self: UIViewController {
    // 如果是列表嵌套列表，需要实现 scrollViewDidScroll(_ scrollView: UIScrollView)，在方法中使用 listViewDidScrollCallback?(scrollView)
    // 同时实现 listScrollView 方法，将 scrollView 返回
    public var listViewDidScrollCallback: ((UIScrollView) -> Void)? {
        get { objc_getAssociatedObject(self, &listControllerViewDidScrollKey) as? (UIScrollView) -> Void }
        set { objc_setAssociatedObject(self, &listControllerViewDidScrollKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }

    public func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> Void) {
        listViewDidScrollCallback = callback
    }

    public func listView() -> UIView { view }

    public func listWillAppear() {
    }

    public func listDidAppear() {
    }

    public func listWillDisappear() {
    }

    public func listDidDisappear() {
    }
}

// 使用 JXPagingView， 如果 UIView 遵守 JXPagingViewListViewDelegate，需要默认实现 listViewDidScrollCallback 和 listView 方法，避免每次都重复写。
@MainActor private var listViewDidScrollKey: Void?
@MainActor extension JXPagingViewListViewDelegate where Self: UIView {
    // 如果是列表嵌套列表，需要实现 scrollViewDidScroll(_ scrollView: UIScrollView)，在方法中使用 listViewDidScrollCallback?(scrollView)
    // 同时实现 listScrollView 方法，将 scrollView 返回
    public var listViewDidScrollCallback: ((UIScrollView) -> Void)? {
        get { objc_getAssociatedObject(self, &listViewDidScrollKey) as? (UIScrollView) -> Void }
        set { objc_setAssociatedObject(self, &listViewDidScrollKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }

    public func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> Void) {
        listViewDidScrollCallback = callback
    }

    public func listView() -> UIView { self }

    public func listWillAppear() {
    }

    public func listDidAppear() {
    }

    public func listWillDisappear() {
    }

    public func listDidDisappear() {
    }
}

// MARK: - 默认遵守 JXSegmentedListContainerViewListDelegate，实现 listView 方法，这样子类就不需要每次都写 listView
/*
 note:
 `JXPagingViewListViewDelegate` 的 `listView` 以及其他方法以及在 JXPagingViewListViewable.swift 文件中默认实现了；
 而 `JXSegmentedListContainerViewListDelegate` 无法像 `JXPagingViewListViewDelegate` 一样使用 `where Self: UIViewController` 进行默认实现，所以只能在`extension UIViewController`中默认实现,避免子类每次都实现 `listView` 方法
 */
extension UIViewController: @MainActor @retroactive JXSegmentedListContainerViewListDelegate {
    // JXSegmentedListContainerViewListDelegate 获取 view 的方法
    public func listView() -> UIView {
        self.view
    }
}

// MARK: - JXSegmentedListContainer 内部滚动视图的手势处理
/*
 note: 这里说明一下，为什么只对 JXSegmentedView 的 JXSegmentedListContainerViewDataSource 进行scrollViewClass(in)默认实现；
 是因为对 JXPagingView 的 JXPagingViewDelegate 进行 scrollViewClassInListContainerView(in) 默认实现会闪退。
 注意观察两个协议的声明和方法的声明还是不一样的。所以在使用 JXPagingView 需要对 listContainerView 内部的 scrollView 进行手势处理，需要单独实现 scrollViewClassInListContainerView(in) 方法，返回 MKJXPagingListContainerScrollView 或者 MKJXPagingListContainerCollectionView。
 */
extension UIViewController {
    /// 默认实现 JXSegmentedListContainerViewDataSource 的 scrollViewClass(in:) 方法；
    /// 根据 listContainerView.type 使用不同的 MKJXSegmentedListContainerScrollView 或者 MKJXSegmentedListContainerCollectionView 手势处理；
    /// 主要为了 iOS26 的 navigationController?.interactiveContentPopGestureRecognizer（全屏手势）处理手势。
    @objc public func scrollViewClass(in listContainerView: JXSegmentedListContainerView) -> AnyClass {
        switch listContainerView.type {
        case .scrollView:
            return MKJXSegmentedListContainerScrollView.self
        case .collectionView:
            return MKJXSegmentedListContainerCollectionView.self
        }
    }
}
