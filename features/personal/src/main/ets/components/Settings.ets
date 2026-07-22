import { StyleConstants } from '@ohos/common';
import { PreferenceModel } from '@ohos/common';
import { promptAction } from '@kit.ArkUI';

@Entry
@Component
export struct Settings {
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0
  @StorageProp('bottomRectHeight') bottomRectHeight: number = 0
  preference = new PreferenceModel()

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
        Text('设置')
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
  SettingItem(icon: Resource, label: string, onClick: () => void) {
    Row() {
      Image(icon)
        .width(20)
        .height(20)
        .margin({ right: 12 })

      Text(label)
        .fontSize(15)
        .fontColor('#333333')
        .layoutWeight(1)

      Image($r('app.media.novel_page_ad_arrow'))
        .width(16)
        .height(16)
    }
    .width(StyleConstants.FULL_WIDTH)
    .height(50)
    .padding({ left: 16, right: 16 })
    .alignItems(VerticalAlign.Center)
    .onClick(onClick)
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        Column({ space: 0 }) {
          this.SettingItem($r('app.media.trash_fill'), '清除缓存', async () => {
            await this.preference.deletePreferences();
            promptAction.showToast({ message: '缓存已清除', duration: 2000 });
          })

          Divider().strokeWidth(0.5).color('#EEEEEE').margin({ left: 16 })

          this.SettingItem($r('app.media.ic_fankui'), '意见反馈', () => {
            promptAction.showToast({ message: '功能开发中', duration: 2000 });
          })
        }
        .width(StyleConstants.FULL_WIDTH)
        .margin({ top: 16 })
        .backgroundColor(Color.White)
        .borderRadius(12)
      }
      .width(StyleConstants.FULL_WIDTH)
    }
    .hideTitleBar(true)
  }
}
