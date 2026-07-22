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
import { VideoModel, CommonDataSource, StyleConstants } from '@ohos/common';

@Entry
@Component
export struct Live {
  @State message: string = '你好世界';
  @State previewUri: Resource = $r('app.media.preview')
  @State curRate: PlaybackSpeed = PlaybackSpeed.Speed_Forward_1_00_X
  @State isAutoPlay: boolean = false
  @State showControls: boolean = true
  @State currentIndex: number = 0
  @State selectedIndex: number = 0
  private buildController: TabsController = new TabsController()
  controller: VideoController = new VideoController()
  private dataSource = new CommonDataSource<VideoModel>([])
  @StorageProp('topRectHeight') topRectHeight: number = 0

  aboutToAppear(): void {
    for (let index = 0; index < 20; index++) {
      this.dataSource.pushData({} as VideoModel)
    }
  }

  @Builder tabBuilder(index: number, name: string) {
    Column() {
      Text(name)
        .fontColor(this.selectedIndex === index ? Color.Red : Color.Black)
        .fontSize(16)
        .fontWeight(this.selectedIndex === index ? 500 : 400)
        .lineHeight(22)
      Divider()
        .width(28)
        .strokeWidth(2)
        .color(Color.Red)
        .opacity(this.selectedIndex === index ? 1 : 0)
    }
    .padding({top:px2vp(this.topRectHeight)})
    .width('100%')
  }

  @Builder
  Live() {
    Column() {
      Row() {
        Text('我的关注').align(Alignment.Start).margin({ left: '6vp' })
          .fontSize(14).fontColor(Color.Gray)
        Divider()
          .vertical(true)
          .color(Color.Grey)
          .height(12)
          .opacity(1)
          .margin({ left: 8, right: 8 })
          .foregroundColor(Color.Black)
          .strokeWidth(1)
        Text('新机场亮灯')
          .fontSize(14)
      }.width(StyleConstants.FULL_WIDTH)

      Image($r('app.media.ic_picture_01'))
        .margin({
          top: '12vp',
          bottom: '12vp',
          left: '6vp'
        })
        .borderRadius(4)

      Divider()
        .strokeWidth(1)
        .margin({
          top: '12vp',
          bottom: '12vp',
          left: '6vp'
        })
    }
    .margin({left:16,right:16})
  }

  @Builder
  SlowLive() {
    Column() {
      Row() {
        Text('今日直播').align(Alignment.Start).margin({ left: '6vp' })
          .fontSize(14).fontColor(Color.Gray)
        Divider()
          .vertical(true)
          .color(Color.Grey)
          .height(12)
          .opacity(1)
          .margin({ left: 8, right: 8 })
          .foregroundColor(Color.Black)
          .strokeWidth(1)
        Text('南京市玄武区玄武湖').fontSize(14)
      }.width(StyleConstants.FULL_WIDTH)

      Image($r('app.media.ic_picture_01'))
        .margin({
          top: '12vp',
          bottom: '12vp',
          left: '6vp'
        })
        .borderRadius(4)

      Divider()
        .strokeWidth(1)
        .margin({
          top: '12vp',
          bottom: '12vp',
          left: '6vp'
        })
    }
    .margin({left:16,right:16})
  }

  @Builder
  FastLive() {
    Column() {
      Row() {
        Row(){
          Divider()
            .vertical(true)
            .color(Color.Red)
            .height(22)
            .opacity(1)
            .margin({ left: 8, right: 8 })
            .strokeWidth(4)

          Text('今日热点')
            .backgroundColor(Color.Transparent)
        }
        .width('70%')
        Row(){
          Text('更多')

          Image($r('app.media.chevron_right'))
            .width('16vp')
        }
        .margin({right:'8vp'})


      }
      .width(StyleConstants.FULL_WIDTH)
      .height('50vp')
      .justifyContent(FlexAlign.SpaceBetween)

      Row(){
        Text('发布会消息')
          .margin({left:'8vp'}).fontSize(14).fontColor(Color.Gray)
        Divider()
          .vertical(true)
          .color(Color.Grey)
          .height(12)
          .opacity(1)
          .margin({ left: 8, right: 8 })
          .foregroundColor(Color.Black)
          .strokeWidth(1)
        Text('做好金融五大篇章').fontSize(14)
      }
      .justifyContent(FlexAlign.Start)
      .width(StyleConstants.FULL_WIDTH)

      Image($r('app.media.ic_picture_01'))
        .margin('8vp').borderRadius(4)

      Row() {
        Image($r('app.media.clock'))
          .width('5%')
          .margin('8vp')

        Text('6-27').fontSize(12)
      }
      .justifyContent(FlexAlign.Start)
      .width(StyleConstants.FULL_WIDTH)

      Divider().strokeWidth(1).margin({left:'8vp',right:'8vp'})

    }
    .margin({left:10,right:10})
  }

  @Builder
  LiveTab() {
    Tabs({ barPosition: BarPosition.Start,index: this.currentIndex, controller: this.buildController }) {
      TabContent() {
        Column(){
          Row(){
            Text().height('13%')
          }
          List() {
            LazyForEach(this.dataSource, (item: VideoModel) => {
              ListItem() {
                this.Live()
              }
            }, (item: VideoModel) => JSON.stringify(item)
            )
          }
          .scrollBar(BarState.Off)
          .width(StyleConstants.FULL_WIDTH)
        }
      }
      .tabBar(this.tabBuilder(0,'关注'))

      TabContent() {
        Column(){
          Row(){
            Text().height('13%')
          }
          List() {
            LazyForEach(this.dataSource, (item: VideoModel) => {
              ListItem() {
                this.SlowLive()
              }
            }, (item: VideoModel) => JSON.stringify(item)
            )
          }
          .scrollBar(BarState.Off)
          .width(StyleConstants.FULL_WIDTH)
        }
      }
      .tabBar(this.tabBuilder(1,'直播'))

      TabContent() {
        Column(){
          Row(){
            Text().height('12%')
          }
          List(){
            LazyForEach(this.dataSource, (item: VideoModel) => {
              ListItem() {
                this.FastLive()
              }
            }, (item: VideoModel) => JSON.stringify(item)
            )
          }
          .scrollBar(BarState.Off)
          .width(StyleConstants.FULL_WIDTH)
        }
      }
      .tabBar(this.tabBuilder(2,'热门'))
    }
    .animationDuration(400)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
    .barHeight(80)
    .barOverlap(true)
    .barBackgroundColor(Color.Gray)
    .onChange((index: number) => {
      // currentIndex控制TabContent显示页签
      this.currentIndex = index
      this.selectedIndex = index
    })
    .onAnimationStart((index: number, targetIndex: number, event: TabsAnimationEvent) => {
      if (index === targetIndex) {
        return
      }
      // selectedIndex控制自定义TabBar内Image和Text颜色切换
      this.selectedIndex = targetIndex
    })
  }

  build() {
    Row() {
      Column() {
        this.LiveTab()
      }
      .width(StyleConstants.FULL_WIDTH)
    }
    .height(StyleConstants.FULL_WIDTH)
  }
}
