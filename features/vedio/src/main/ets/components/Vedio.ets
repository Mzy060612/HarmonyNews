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
import { VideoModel, CommonDataSource } from '@ohos/common';


@Component
export struct Vedio {
  @State message: string = 'Hello World';
  @State videoSrc: Resource = $rawfile('videoTest.mp4')
  @State previewUri: Resource = $r('app.media.preview')
  @State curRate: PlaybackSpeed = PlaybackSpeed.Speed_Forward_1_00_X
  @State isAutoPlay: boolean = false
  @State showControls: boolean = true
  @State currentIndex: number = 0
  @State selectedIndex: number = 0
  private buildController: TabsController = new TabsController()
  controller: VideoController = new VideoController()
  private dataSource = new CommonDataSource<VideoModel>([])
  @Consume('pageStack') pageStack: NavPathStack;
  @StorageProp('topRectHeight') topRectHeight: number = 0

  aboutToAppear(): void {
    for (let index = 0; index < 20; index++) {
      this.dataSource.pushData({} as VideoModel)
    }
  }

  @Builder
  tabBuilder(index: number, name: string) {
    Column() {
      Text(name)
        .fontColor(Color.Red)
        .fontSize(16)
        .fontWeight(500)
        .lineHeight(22)
      Divider()
        .strokeWidth(2)
        .color(Color.Red)
        .opacity(1)
        .width(28)
    }
    .width('100%')
    .padding({top:px2vp(this.topRectHeight)})
  }

  @Builder
  VideoTab() {
    Tabs({ barPosition: BarPosition.Start, index: this.currentIndex, controller: this.buildController }) {
      TabContent() {
        Grid() {
          LazyForEach(this.dataSource, (item: VideoModel) => {
            GridItem() {
              Image($r('app.media.ic_picture_01'))
                .width('90%')
                .height(104)
                .borderRadius(4)
                .onClick(() => {
                  this.pageStack.pushPathByName("VideoPlayer", null)
                })
            }
          }, (item: VideoModel) => JSON.stringify(item))
        }
        .columnsTemplate('1fr 1fr')
        .scrollBar(BarState.Off)
        .rowsGap(16)
        .padding({ top: 16 })
        .margin({ left: 10, right: 10 })
      }
      .tabBar(this.tabBuilder(0, '视频'))
    }
    .animationDuration(400)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
    .barHeight(80)
    .barBackgroundColor('#fac4c4c4')
  }

  build() {
    Column() {
      this.VideoTab()
    }
  }
}
