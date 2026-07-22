# 实现新闻资讯展示

## 简介
本设计为新闻日报类应用APP的鸿蒙化架构设计实践，应用设备形态只有手机端，提供新闻日报类应用常见的新闻资讯展示，新闻视频播放，用户评论互动等应用功能。

## 效果预览
![效果](example.gif)

## 约束与限制
1. 本示例仅支持标准系统上运行，支持设备：华为手机。
2. 本示例为Stage模型，支持HarmonyOS 5.0.1 Release SDK及以上版本。
3. 本示例需要使用DevEco Studio 5.0.1 Release及以上版本进行编译运行。

## 工程目录
```
├── common/src/main/ets/
│   ├── components                                 // 基础组件
│   │   ├── CommonWeb.ets                          // 通用web
│   │   └── LocalList.ets                          // 本地生活列表组件
│   ├── constants                                  // 通用常量
│   │   ├── BreakpointConstants.ets                // 断点
│   │   ├── CommonConstants.ets                    // 通用样式
│   │   └── StyleConstants.ets                     // 通用样式
│   ├── preferences                                // 首选项
│   │   └── Preferences.ets                        // 首选项
│   ├── utils                                      // 通用工具类
│   │   ├── BreakpointSystem.ets                   // 断点系统管理
│   │   ├── BreakpointType.ets                     // 断点类型
│   │   ├── CommonDataSource.ets                   // 通用数据管理
│   │   ├── HttpUtil.ets                           // http请求
│   │   └── Logger.ets                             // 日志
│   └── viewmodel                                  // 数据模型
│       ├── LocalDataModel.ets                     // 本地生活model
│       ├── NewsData.ets                           // 新闻model
│       ├── NewsDataSource.ets                     // 新闻数据model
│       ├── VideoModel.ets                         // 视频model
│       └── ViewData.ets                           // 视频model
├── feature:
│   ├── live/src/main/ets/
│   │   └── components                     
│   │       └── Live.ets                           // 直播页
│   ├── news/src/main/ets/
│   │   ├── components               
│   │   │   ├── AllClass.ets                       // 所有分类
│   │   │   ├── Comment.ets                        // 新闻评论
│   │   │   ├── PullToRefreshNews.ets              // 上拉加载下拉刷新
│   │   │   └── NewsContent.ets                    // 新闻详情
│   │   └── viewmodel 
│   │       └── NewsModel.ets                      // 新闻model  
│   ├── personal/src/main/ets/
│   │   ├── components  
│   │   │   ├── MyComment.ets                      // 我的评论
│   │   │   └── Personal.ets                       // 个人中心
│   │   └── viewmodel                     
│   │       └── QuitLoginDialog.ets                // 退出登录弹窗
│   └── vedio/src/main/ets/
│       └── components  
│           ├── Vedio.ets                          //视频页
│           └── VedioPlayer.ets
└── product/phone/src/main/ets/
    ├── constants                     
    │   ├── CommonConstants.ets                    // 页面常量
    │   └── PageConstants.ets                      // 页面常量
    ├── database                     
    │   ├── tables                                 // 主页model
    │   │   └── AccountTable.ets                   // 工具类
    │   └── Rdb.ets                                // rdb数据库
    ├── entryability
    │   └── EntryAbility.ets                      // 程序入口
    ├── entrybackupability
    │   └── EntryBackupAbility.ets
    ├── pages
    │   ├── LoginPage.ets                         // 登录页面
    │   ├── MainPage.ets                          // 首页
    │   ├── SplashPage.ets                        // 开屏页面
    │   └── VerifyPage.ets                        // 注册页面
    └── viewmodel                     
        ├── AccountInfo.ets                       // 页面常量
        ├── ConstantsInterface.ets                // 页面常量
        └── MainPageData.ets                      // 主页model
```

 