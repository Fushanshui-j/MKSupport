# MKJXSupport

为 JXPagingView 和 JXSegmentedView 提供列表联动、手势处理及标题背景。支持 iOS 16+，使用 Swift 6.2 或更高版本的工具链。

## 运行示例

用 Xcode 打开 [示例工程](Example/MKJXSupportExample.xcodeproj)，选择 iPhone 模拟器或真机，按 ⌘R。工程通过相对路径引用本地包。[查看完整示例](Example/MKJXSupportExample.swift)。

示例通过 Coordinator 持有数据源。切换标签查看选中背景。请在使用 JXSegmentedView 时导入同名模块。需要分页联动时可将 pagingView.listContainerView 赋给 segmented.listContainer。此模块为 JXPagingListContainerView 和 UIViewController 添加协议遵守，接入前请检查已有扩展是否重复。

## Swift Package Manager

本地开发时在 Xcode 中选择 File → Add Package Dependencies → Add Local，选择本仓库根目录并勾选 `MKJXSupport`。使用远程版本时，添加以下依赖，并在目标的 dependencies 中添加 `.product(name: "MKJXSupport", package: "MKJXSupport")`。

```swift
.package(url: "https://github.com/Fushanshui-j/MKJXSupport.git", from: "1.0.0")
```

## CocoaPods

在 Podfile 的应用 target 内添加以下一行，按实际目录调整路径，再运行 `pod install` 并打开生成的 workspace。

```ruby
pod 'MKJXSupport', :path => '../MKJXSupport'
# 使用远程版本时，可将上面一行替换成下面一行
# pod 'MKJXSupport', :git => 'https://github.com/Fushanshui-j/MKJXSupport.git', :tag => '1.0.0'
```

依赖情况：JXPagingView 2.1.3 与 JXSegmentedView 1.4.1。

## 使用片段

```swift
import MKJXSupport
import JXSegmentedView

let dataSource = MKJXSegmentedTitleBackgroundDataSource()
dataSource.titles = ["推荐", "关注", "收藏"]
dataSource.backgroundCornerRadius = 13
dataSource.backgroundSelectedColors = Array(repeating: .systemTeal, count: 3)
dataSource.titleSelectedColor = .white
dataSource.titleNormalColor = .label
let segmented = JXSegmentedView()
segmented.dataSource = dataSource
```

## 作者

[Fushanshui](https://github.com/Fushanshui-j)

## 许可

见 [LICENSE](LICENSE)。
## 在 Xcode 27 中编译 CocoaPods 依赖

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
