# YS 图片与视频仅开屏 SDK，不与 YSIFLYADLib 同时链接。

Pod::Spec.new do |s|
  s.name     = 'YSIFLYADLibSplash'
  s.version = '6.6.0'
  s.summary  = '萤石 YS 图片和视频仅开屏广告 SDK。'
  s.homepage = 'https://github.com/LJMcarryu/YSIFLYADLibSplash_iOS'
  s.author   = { 'LJMcarryu' => 'jmliu6@iflytek.com' }
  s.source = { :http => 'https://download-adsdk.voiceads.cn/ios_sdk/6.6.0/ys-splash/YSIFLYADLib-SplashOnly-6.6.0.zip', :sha256 => '625081a300b1df77a04be8dde4e3171288e0647b62eae03e53c83b6bea95c8c7' }
  s.license  = { :type => 'MIT', :file => 'LICENSE' }
  s.platform = :ios, '11.0'
  s.static_framework = true
  s.vendored_frameworks = 'YSIFLYADLib.xcframework'
  s.resources = ['YSAdvSDK.bundle']
  s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '$(inherited) -ObjC' }
  # 静态 XCFramework 最终由宿主 App 链接，必须把 -ObjC 传播到 aggregate/user target。
  s.user_target_xcconfig = { 'OTHER_LDFLAGS' => '$(inherited) -ObjC' }
  s.frameworks = 'AdSupport'
  # iOS 14 起使用 ATT；弱链接保证 iOS 11～13 不要求该系统 framework 存在。
  s.weak_frameworks = 'AppTrackingTransparency'
end
