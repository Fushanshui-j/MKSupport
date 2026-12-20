# MKSupport

为 JXPagingView 和 JXSegmentedView 提供列表联动、手势处理及标题背景。支持 iOS 16+，使用 Swift 6.2 或更高版本的工具链。

[集成](#集成) · [快速开始](#快速开始) · [公开接口](#公开接口) · [运行示例](#运行示例) · [常见问题](#常见问题)

## 集成

### Swift Package Manager

在 Xcode 的 Add Package Dependencies 中输入 `https://github.com/Fushanshui-j/MKSupport.git`，选择分支 `master`，将 `MKSupport` 添加到 App Target。手写 Package.swift 时，分别加入以下两项。

```swift
// Package.dependencies
.package(url: "https://github.com/Fushanshui-j/MKSupport.git", branch: "master")

// target.dependencies
.product(name: "MKSupport", package: "MKSupport")
```

### CocoaPods

```ruby
pod 'MKSupport', :git => 'https://github.com/Fushanshui-j/MKSupport.git', :branch => 'master'
```

执行 `pod install` 后打开工作区。两种方式任选其一。

## 快速开始

把下面这段放进页面里就能看到效果。完整交互见 [示例源码](Example/MKSupport/Example.swift)。

```swift
import UIKit
import JXPagingView
import JXSegmentedView
import MKSupport

// 在遵守 JXPagingViewDelegate 的控制器中声明属性
private let source = MKSegmentedTitleBackgroundDataSource()
private let segmented = JXSegmentedView()
private lazy var paging = JXPagingView(delegate: self, listContainerType: .scrollView)

// 在 viewDidLoad 中配置
source.titles = ["灵感", "收藏", "最近"]
segmented.dataSource = source
segmented.listContainer = paging.listContainerView
view.addSubview(paging)
```

## 公开接口

### 分页效果

UIKit 示例提供吸顶分页和图文分段，每种都能选择 UIScrollView 或 UICollectionView。下图为同一列表上滑前后。紫色头部收起，分段标题固定在导航栏下方，子列表继续滚动。

<img src="Docs/MKSupport1.jpg" width="275" alt="MKSupport 示例">
<img src="Docs/MKSupport3.jpg" width="275" alt="上滑后标题吸顶">

### 案例演练 · 分别验证吸顶联动和侧滑返回

| 示例入口 | 操作 | 预期结果 |
| --- | --- | --- |
| UIScrollView 分页 | 在「灵感」页连续上滑 | 紫色头部先收起，标题吸顶后列表继续滚动 |
| UICollectionView 分页 | 上滑后下拉回顶部 | 子列表回到顶部后，头部重新展开 |
| UIScrollView 分段 | 点「收藏」，再左右滑动 | 标题选中背景和当前内容同步切换 |
| UICollectionView 分段 | 从「最近」向右滑回「收藏」 | 内容切换到上一页，当前控制器仍在导航栈中 |

在四个入口中分别回到第一项「灵感」，从屏幕左边缘向右滑动，验证能否返回示例首页。再试一次只滑一小段后取消，检查当前页是否仍能横向翻页。

### 按现象定位源码

- **标题切换但列表不动**　从 `MKPagingController` 或 `MKSegmentController` 查看容器绑定，核对标题与列表数量、顺序。
- **头部无法继续收起或展开**　对照下文第一节，检查 `listScrollView()` 返回的滚动视图，以及滚动回调是否传给分页容器。
- **第一页无法侧滑返回**　对照第二节，确认实际创建的滚动容器使用了对应的手势适配类。分别测试两种容器，避免只为其中一种注册适配。

### 1. MKPagingViewListViewable.swift

[查看扩展源码](MKSupport/Classes/MKPagingViewListViewable.swift) · [查看完整示例](Example/MKSupport/Example.swift)

这个文件提供三处衔接。首先，`JXPagingListContainerView` 遵守了 `JXSegmentedViewListContainer`，可以把吸顶分页的列表容器直接交给分段视图。标题与列表必须使用相同的数量和顺序，控制器要强引用数据源。

```swift
import UIKit
import JXPagingView
import JXSegmentedView
import MKSupport

// 在遵守 JXPagingViewDelegate 的控制器中声明属性
private let source = MKSegmentedTitleBackgroundDataSource()
private let segmented = JXSegmentedView()
private lazy var paging = JXPagingView(delegate: self, listContainerType: .scrollView)

// 在 viewDidLoad 中配置
source.titles = ["灵感", "收藏", "最近"]
segmented.dataSource = source
segmented.listContainer = paging.listContainerView
view.addSubview(paging)
```

在 `viewForPinSectionHeader(in:)` 中返回 `segmented`，在 `heightForPinSectionHeader(in:)` 中返回对应高度。页面布局时给 `paging` 设置有效尺寸。完整实现见示例的 `MKPagingController`。

其次，遵守 `JXPagingViewListViewDelegate` 的 UIViewController 和 UIView 可以复用默认的 `listView()`、列表生命周期方法及关联对象保存的回调。子列表需要返回真正纵向滚动的视图，并把实际滚动事件转发给分页容器。

```swift
final class MKPage: UITableViewController, @MainActor JXPagingViewListViewDelegate {
    func listScrollView() -> UIScrollView { tableView }

    override func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }
}
```

如果头部不吸顶或回弹时位置异常，先检查回调是否被转发，以及 `listScrollView()` 是否与回调里的滚动视图一致。

最后，扩展为 UIViewController 添加了 `JXSegmentedListContainerViewListDelegate` 遵守。仅使用分段容器时，可直接返回控制器。若项目已经为这些 UIKit 或 JX 类型添加了相同的协议遵守、同名方法，请先去除重复定义。

### 2. MKPanGesScrollView.swift

[查看手势源码](MKSupport/Classes/MKPanGesScrollView.swift)

| 横向容器 | .scrollView | .collectionView |
|---|---|---|
| JXPagingView | MKPagingListContainerScrollView | MKPagingListContainerCollectionView |
| JXSegmentedView | MKSegmentedListContainerScrollView | MKSegmentedListContainerCollectionView |

**吸顶分页**需要显式实现 `JXPagingViewDelegate` 的以下方法。返回类型要与初始化时的 `listContainerType` 一致。

```swift
func scrollViewClassInListContainerView(in pagingView: JXPagingView) -> AnyClass? {
    if collection { return MKPagingListContainerCollectionView.self }
    return MKPagingListContainerScrollView.self
}
```

**独立分段**的控制器作为 `JXSegmentedListContainerViewDataSource` 时，UIViewController 扩展提供的 `scrollViewClass(in:)` 会根据容器类型选择对应类。只实现列表数量和创建方法即可。若数据源是单独的 NSObject，请自行实现这个可选方法。

```swift
private lazy var container = JXSegmentedListContainerView(dataSource: self, type: .collectionView)

func numberOfLists(in listContainerView: JXSegmentedListContainerView) -> Int { 3 }

func listContainerView(_ listContainerView: JXSegmentedListContainerView,
                       initListAt index: Int) -> JXSegmentedListContainerViewListDelegate {
    MKListController(page: index)
}
```

在独立分段页面中设置 `segmented.listContainer = container`。两种模式都应在每次创建列表时返回新实例。

### 如何验证手势

<img src="Docs/MKSupport4.jpg" width="275" alt="左滑后收藏标题与列表同步切换">

1. 从示例首页 push 到任一页面，在列表中部向左滑，标题和内容应同步换页。
2. 在第二页中部向右滑，验证能回到第一页。第一页向右拖动时，横向容器放弃此次手势，让外层有机会处理。
3. 手指位于窗口左侧 30 pt 内并向右移动时，容器也会让出手势。分页容器还会在最后一页继续向左滑时让出手势，便于嵌套分页。

这些类通过 `gestureRecognizerShouldBegin` 判断自身的 pan 手势，实际返回由导航控制器决定。它们不会开启已被禁用的返回手势。现有边缘判断按从左到右的界面编写。

### 3. 标签背景

<img src="Docs/MKSupport2.jpg" width="275" alt="图文分段及选中背景">

- 文字标签使用 `MKSegmentedTitleBackgroundDataSource`，可设置选中背景、圆角、边框颜色和宽度。
- 图文标签使用 `MKSegmentedTitleImageBackgroundDataSource`，示例用 `normalImageInfos` 和 `loadImageClosure` 加载系统图标。
- 两套数据源会注册配套 Cell 并生成 ItemModel。颜色和边框数组按标题下标对应，无需手动注册 Cell。

## 运行示例

```bash
git clone https://github.com/Fushanshui-j/MKSupport.git
open MKSupport/Example/MKSupportExample.xcodeproj
```

用支持 Swift 6.2 的 Xcode 打开[示例工程](Example/MKSupportExample.xcodeproj)，选择 **MKSupportExample** 和 iOS 16 或更高版本的 iPhone 模拟器，按 **⌘R**。工程直接引用仓库内的组件源码。首次解析第三方依赖时需要联网，真机运行还需选择签名团队。

[查看完整示例源码](Example/MKSupport/Example.swift) · 集成到已有 App 时，只需参考页面和调用逻辑，保留自己项目的 App 入口。

<img src="Docs/Example.jpg" width="280" alt="MKSupport 示例在 iPhone 模拟器中的运行效果">

### 操作步骤与预期结果

首页用两类页面分别演示垂直联动和水平分页。每类页面都能切换底层容器。先进入任意页面再返回，右上角「上次浏览」会启用。点击会以同一容器类型重新创建页面，方便重复比较手势，不会保留上次滚动位置。

| 阅读顺序 | 示例中的类型 | 负责的工作 |
| --- | --- | --- |
| 1 | `MKDemoController` | 用工厂创建页面，避免复用已出栈的控制器 |
| 2 | `MKPagingController` | 搭建头部、吸顶标题和 JXPagingView 列表 |
| 3 | `MKListController` | 将真实滚动视图和滚动回调交给分页容器 |
| 4 | `MKSegmentController` | 在不需要吸顶时单独联动分段标题和内容 |

排查时先单独运行「分段」验证水平切换，再运行「分页」验证纵向交接。这样能区分横向手势竞争和子列表未转发滚动事件。

CocoaPods 示例打开 `Example/MKSupport.xcworkspace`。Swift Package Manager 示例打开 `Example/MKSupportExample.xcodeproj`。

## 常见问题

### 在 Xcode 27 中编译 CocoaPods 依赖

如果第三方依赖的部署版本过低，在 Podfile 的现有 post_install 中合并以下逻辑，再执行 pod install。仅调整本组件依赖中低于 iOS 16 的目标。

```ruby
post_install do |installer|
  installer.pods_project.targets.each do |target|
    next unless target.name.match?(/^(JXPagingView|JXSegmentedView)(-|$)/)
    target.build_configurations.each do |config|
      version = config.build_settings['IPHONEOS_DEPLOYMENT_TARGET']
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0' if version && version.to_f < 16
    end
  end
end
```


## 作者与许可

[Fushanshui](https://github.com/Fushanshui-j) · [LICENSE](LICENSE)
