/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
@Entry
@Component
export struct AllClass {
  @State message: string = 'Hello World'
  @State dataSource: string[] =
    ['头条', '政情', '时评', '汽车', '视觉', '经济', '文化', '民生', '文件', '理论', '人事', '活动', '风采', '专题']
  @State countSource: string[] =
    ['玄武', '秦淮', '建邺', '鼓楼', '浦口', '栖霞', '雨花台', '江宁', '六合', '溧水', '高淳']
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight')topRectHeight:number=0
  @Builder
  Title() {
    Column() {
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
        Text('华为日报')
          .height(28)
          .width(88)
          .fontColor('#FFFFFF')
          .fontSize(20)
          .fontWeight(Color.Black)
          .margin({ left: 14 })

        Row() {
          Image($r('app.media.magnifyingglass'))
            .width(16)
            .height(16)
            .margin({ left: 12 })
          Text('Search')
            .width(144)
            .height(22)
            .fontSize(14)
            .fontFamily('鸿蒙黑体')
            .margin({ right: 12 })
        }
        .alignItems(VerticalAlign.Center)
        .borderRadius(24)
        .height(28)
        .width(192)
        .backgroundColor(Color.White)
        .margin({
          left: 14,
          right: 16
        })

        Image($r('app.media.scan'))
          .height(24)
          .width(24)
          .margin({ right: 18 })
      }
      .padding({top:px2vp(this.topRectHeight)})
      .backgroundColor('#E84026')
      .height(88)
    }
  }

  @Builder
  Mine() {
    Column() {
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween }) {
        Row() {
          Text('我的频道')
            .fontSize(14)
            .margin({ right: 8, left: 16, top: 8 })
            .width(56)
            .height(20)
            .fontColor(Color.Black)
            .fontWeight('medium ')
            .lineHeight(20)

          Text('点击进入频道')
            .fontSize(12)
            .fontWeight('regular ')
            .width(72)
            .height(16)
            .margin({ top: 10 })

        }.justifyContent(FlexAlign.Start)

        Row() {
          Text('编辑')
            .fontSize(14)
            .width(28)
            .height(20)
            .margin({ right: 8 })
            .fontWeight('regular ')
            .fontColor('#E84026')

          Image($r('app.media.xmark')).width(13).height(13).margin({ right: 16 })
            .onClick(() => {
              this.pageStack.pop()
            })
        }
        .margin({ top: 8 })
      }

      Grid() {
        ForEach(this.dataSource, (item: string) => {
          GridItem() {
            Button('' + item, { type: ButtonType.Capsule })
              .fontSize(14)
              .width(70)
              .height(28)
              .fontColor(Color.Black)
              .fontWeight('regular')
              .borderRadius(56)
              .margin({ top: 16 })
              .backgroundColor('#EFEFEF')
              .onClick(() => {
                this.pageStack.clear()
              })
          }
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
    .width('100%')
    .margin({ bottom: '12vp' })
  }

  @Builder
  Count() {
    Column() {
      Row() {
        Text('区县')
          .fontColor(Color.Black)
          .margin({ left: 16 })
          .fontSize(14)
      }
      .align(Alignment.Start)
      .width('100%')

      Grid() {
        ForEach(this.countSource, (item: string) => {
          GridItem() {
            Button('' + item, { type: ButtonType.Capsule })
              .fontSize(14)
              .width(70)
              .height(28)
              .fontColor(Color.Black)
              .fontWeight('regular')
              .borderRadius(56)
              .margin({ top: 16 })
              .backgroundColor('#EFEFEF')
              .onClick(() => {
                this.pageStack.clear()
              })
          }
        })
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
    .width('100%')
    .margin({ top: 16 })
  }

  build() {
    NavDestination() {

      Column() {
        this.Title()
        Scroll() {
          Column() {
            this.Mine()
            this.Count()
          }
        }
      }
      .width('100%')
    }
    .hideTitleBar(true)
  }
}