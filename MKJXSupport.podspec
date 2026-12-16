Pod::Spec.new do |s|
  s.name = 'MKJXSupport'
  s.version = '1.0.0'
  s.summary = '为 JXPagingView 和 JXSegmentedView 提供列表联动、手势处理及标题背景。'
  s.homepage = 'https://github.com/Fushanshui-j/MKJXSupport'
  s.author = 'Fushanshui'
  s.license = { :type => 'Proprietary', :file => 'LICENSE' }
  s.source = { :git => 'https://github.com/Fushanshui-j/MKJXSupport.git', :tag => s.version.to_s }
  s.ios.deployment_target = '16.0'
  s.swift_version = '6.0'
  s.source_files = 'Sources/MKJXSupport/**/*.swift'
  s.dependency 'JXPagingView/Paging', '~> 2.1'
  s.dependency 'JXSegmentedView', '~> 1.4'
end
