import { StyleConstants } from '@ohos/common';

@Entry
@Component
export struct About {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0
  @StorageProp('bottomRectHeight') bottomRectHeight: number = 0

  @Builder
  Title() {
    Row() {
      Row() {
        Image($r('app.media.chevron_backward')).width(9).height(16)
          .margin({ left: 30 })
          .onClick(() => {
            this.pageStack.pop()
          })
      }.justifyContent(FlexAlign.Start)
      .width('10%')

      Row() {
        Text('关于')
          .fontColor(Color.White)
          .fontSize(16)
      }
      .width('75%')
      .justifyContent(FlexAlign.Center)
    }
    .padding({ top: px2vp(this.topRectHeight), bottom: px2vp(this.bottomRectHeight) })
    .width('100%')
    .backgroundColor('#E84026')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }

  @Builder
  AppInfo() {
    Column({ space: 12 }) {
      Text('新闻日报')
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#E84026')
        .margin({ top: 20 })

      Text('v1.0.0')
        .fontSize(14)
        .fontColor(Color.Gray)
    }
    .width(StyleConstants.FULL_WIDTH)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  SectionCard(title: string, content: string) {
    Column({ space: 8 }) {
      Text(title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')

      Text(content)
        .fontSize(14)
        .fontColor('#666666')
        .lineHeight(22)
    }
    .width('90%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ top: 16 })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        Scroll() {
          Column({ space: 0 }) {
            this.AppInfo()

            this.SectionCard('项目介绍',
              '本应用为新闻日报类APP的鸿蒙化架构设计实践，提供新闻资讯展示、新闻视频播放、用户评论互动等功能。')

            this.SectionCard('小组信息',
              '本项目为小组协作完成，涵盖首页新闻展示、视频播放、直播页、个人中心等多个功能模块的开发与完善。')

            this.SectionCard('技术栈',
              'HarmonyOS 5.0+ / ArkTS / Stage模型 / DevEco Studio')
          }
          .width(StyleConstants.FULL_WIDTH)
          .alignItems(HorizontalAlign.Center)
          .padding({ bottom: 40 })
        }
      }
      .width(StyleConstants.FULL_WIDTH)
    }
    .hideTitleBar(true)
  }
}
