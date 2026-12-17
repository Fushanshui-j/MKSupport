//  Created by Fushanshui

import UIKit
import MKSupport

@main
final class MKAppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication,
                     configurationForConnecting session: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: nil, sessionRole: session.role)
        configuration.delegateClass = MKSceneDelegate.self
        return configuration
    }
}

final class MKSceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        let window = UIWindow(windowScene: scene)
        let navigation = UINavigationController(rootViewController: MKDemoController())
        navigation.view.tintColor = .systemIndigo
        window.rootViewController = navigation
        window.makeKeyAndVisible()
        self.window = window
    }
}


/// 垂直排列演示内容，窄屏和横屏下可滚动。
@MainActor
class MKGallery: UIViewController {
    let stack = UIStackView()
    let status = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)
        stack.axis = .vertical
        stack.spacing = 14
        stack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(stack)
        let guide = scroll.contentLayoutGuide
        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            stack.topAnchor.constraint(equalTo: guide.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: guide.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: guide.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: guide.bottomAnchor, constant: -24),
            stack.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -40)
        ])
        status.textColor = .secondaryLabel
        status.font = .preferredFont(forTextStyle: .subheadline)
        status.numberOfLines = 0
    }

    func section(_ text: String) {
        let label = UILabel()
        label.text = text
        label.font = .preferredFont(forTextStyle: .headline)
        stack.addArrangedSubview(label)
    }

    func row(_ views: [UIView], equal: Bool = true) {
        let line = UIStackView(arrangedSubviews: views)
        line.spacing = 12
        line.alignment = .center
        line.distribution = equal ? .fillEqually : .fill
        stack.addArrangedSubview(line)
    }

    func action(_ title: String, _ block: @escaping () -> Void) -> UIButton {
        var config = UIButton.Configuration.tinted()
        config.title = title
        config.cornerStyle = .medium
        config.buttonSize = .large
        return UIButton(configuration: config, primaryAction: UIAction { _ in block() })
    }
}

import JXPagingView
import JXSegmentedView

final class MKDemoController: MKGallery {
    private var openLast: (() -> Void)?

    private func show(_ makePage: @escaping () -> UIViewController) {
        openLast = { [weak self] in self?.navigationController?.pushViewController(makePage(), animated: true) }
        navigationItem.rightBarButtonItem?.isEnabled = true
        openLast?()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "MKSupport"
        // 通过同一路径反复打开两类容器，便于比较返回手势。
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "上次浏览", primaryAction: UIAction { [weak self] _ in
            guard let self, let openLast else { return }
            openLast()
        })
        navigationItem.rightBarButtonItem?.isEnabled = false
        section("吸顶分页  ·  JXPagingView")
        for collection in [false, true] {
            stack.addArrangedSubview(action(collection ? "UICollectionView 分页" : "UIScrollView 分页") { [weak self] in
                self?.show {
                    let page = MKPagingController()
                    page.collection = collection
                    return page
                }
            })
        }
        section("图文分段  ·  JXSegmentedView")
        for collection in [false, true] {
            stack.addArrangedSubview(action(collection ? "UICollectionView 分段" : "UIScrollView 分段") { [weak self] in
                self?.show {
                    let page = MKSegmentController()
                    page.collection = collection
                    return page
                }
            })
        }
        status.text = "上下滚动观察吸顶，左右滑动切换列表。回到第一页后，从屏幕左侧向右滑动返回。"
        stack.addArrangedSubview(status)
    }
}

private let titles = ["灵感", "收藏", "最近"]

/// 吸顶分页使用文字背景数据源，显式指定分页容器的滚动类。
final class MKPagingController: UIViewController, @MainActor JXPagingViewDelegate {
    var collection = false
    private let segmented = JXSegmentedView()
    private let source = MKSegmentedTitleBackgroundDataSource()
    private lazy var paging = JXPagingView(delegate: self, listContainerType: collection ? .collectionView : .scrollView)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = collection ? "UICollectionView 分页" : "UIScrollView 分页"
        source.titles = titles
        source.backgroundCornerRadius = 16
        source.backgroundHeight = 32
        source.backgroundWidthIncrement = 18
        source.backgroundSelectedColors = Array(repeating: .systemIndigo, count: titles.count)
        source.backgroundBorderNormalColors = Array(repeating: .systemGray4, count: titles.count)
        source.backgroundBorderNormalWidths = Array(repeating: 1, count: titles.count)
        source.backgroundBorderSelectedWidths = Array(repeating: 0, count: titles.count)
        source.titleSelectedColor = .white
        source.titleNormalColor = .label
        segmented.backgroundColor = .systemBackground
        segmented.dataSource = source
        segmented.listContainer = paging.listContainerView
        view.addSubview(paging)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        paging.frame = view.safeAreaLayoutGuide.layoutFrame
    }

    func tableHeaderViewHeight(in pagingView: JXPagingView) -> Int { 146 }
    func tableHeaderView(in pagingView: JXPagingView) -> UIView {
        let banner = UILabel()
        banner.text = "  ✦  我的灵感簿\n  上滑固定标签，左右切换列表"
        banner.numberOfLines = 2
        banner.font = .systemFont(ofSize: 21, weight: .semibold)
        banner.textAlignment = .center
        banner.textColor = .white
        banner.backgroundColor = .systemIndigo
        return banner
    }

    func heightForPinSectionHeader(in pagingView: JXPagingView) -> Int { 58 }
    func viewForPinSectionHeader(in pagingView: JXPagingView) -> UIView { segmented }
    func numberOfLists(in pagingView: JXPagingView) -> Int { titles.count }

    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> JXPagingViewListViewDelegate {
        MKListController(page: index)
    }

    func scrollViewClassInListContainerView(in pagingView: JXPagingView) -> AnyClass? {
        if collection { return MKPagingListContainerCollectionView.self }
        return MKPagingListContainerScrollView.self
    }
}

/// 分段容器直接使用 UIViewController 扩展提供的 scrollViewClass(in:)。
final class MKSegmentController: UIViewController, @MainActor JXSegmentedListContainerViewDataSource {
    var collection = false
    private let segmented = JXSegmentedView()
    private let source = MKSegmentedTitleImageBackgroundDataSource()
    private lazy var container = JXSegmentedListContainerView(dataSource: self, type: collection ? .collectionView : .scrollView)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = collection ? "UICollectionView 分段" : "UIScrollView 分段"
        view.backgroundColor = .systemBackground
        source.titles = titles
        source.titleImageType = .leftImage
        source.normalImageInfos = ["lightbulb.fill", "heart.fill", "clock.fill"]
        source.imageSize = CGSize(width: 16, height: 16)
        source.loadImageClosure = { imageView, name in
            MainActor.assumeIsolated {
                imageView.image = UIImage(systemName: name)
                imageView.tintColor = .systemIndigo
            }
        }
        source.backgroundHeight = 36
        source.backgroundCornerRadius = 18
        source.backgroundWidthIncrement = 12
        source.backgroundSelectedColors = Array(repeating: .systemIndigo.withAlphaComponent(0.15), count: titles.count)
        source.titleNormalColor = .secondaryLabel
        source.titleSelectedColor = .systemIndigo
        segmented.dataSource = source
        segmented.listContainer = container
        view.addSubview(segmented)
        view.addSubview(container)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let area = view.safeAreaLayoutGuide.layoutFrame
        (segmented.frame, container.frame) = area.divided(atDistance: 60, from: .minYEdge)
    }

    func numberOfLists(in listContainerView: JXSegmentedListContainerView) -> Int { titles.count }
    func listContainerView(_ listContainerView: JXSegmentedListContainerView,
                           initListAt index: Int) -> JXSegmentedListContainerViewListDelegate {
        MKListController(page: index)
    }
}

/// 两种容器复用列表实现，每次由数据源创建独立实例。
final class MKListController: UITableViewController, @MainActor JXPagingViewListViewDelegate {
    private let page: Int

    init(page: Int) {
        self.page = page
        super.init(style: .plain)
    }

    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.contentInsetAdjustmentBehavior = .never
        tableView.rowHeight = 70
        tableView.accessibilityIdentifier = "MKList"
        tableView.accessibilityLabel = "作品列表"
        tableView.allowsSelection = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "row")
    }

    func listScrollView() -> UIScrollView { tableView }
    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 32 }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "row", for: indexPath)
        let items = ["城市剪影", "山间日出", "海岸散步", "室内设计", "秋日花园", "沙漠星空"]
        let index = (indexPath.row + page * 2) % items.count
        let symbols = ["building.2", "sunrise", "water.waves", "chair", "leaf", "moon.stars"]
        var item = cell.defaultContentConfiguration()
        item.text = items[index]
        item.secondaryText = titles[page] + String(format: "  /  %02d", indexPath.row + 1)
        item.secondaryTextProperties.color = .secondaryLabel
        item.image = UIImage(systemName: symbols[index])
        item.imageProperties.tintColor = [UIColor.systemBlue, .systemOrange, .systemTeal, .systemBrown, .systemGreen, .systemIndigo][index]
        cell.contentConfiguration = item
        return cell
    }
}
