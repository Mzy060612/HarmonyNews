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
import { NewsData, PreferenceModel } from '@ohos/common';

@Entry
@Component
export struct MyComment {
  @State message: string = 'Hello World';
  @State time: string = '2小时前'
  @State newsData: NewsData = new NewsData();
  preference = new PreferenceModel()
  @StorageProp('topRectHeight') topRectHeight: number = 0
  @StorageProp('bottomRectHeight') bottomRectHeight: number = 0
  @Consume('pageStack') pageStack: NavPathStack;

  async aboutToAppear() {
    await this.preference.getPreferencesFromStorage();
    this.preference.getNewsData().then((resultData: NewsData) => {
      if (resultData) {
        this.newsData = resultData;
      }
    });
  }

  @Builder
  Title() {
    Row() {
      Row() {
        Image($r('app.media.chevron_backward')).width(9).height(16)
          .margin({ left: 30})
          .onClick(() => {
            this.pageStack.pop()
          })
      }.justifyContent(FlexAlign.Start)
      .width('10%')

      Row() {
        Text('我的评论')
          .fontColor(Color.White)
          .fontSize(16)
      }
      .width('75%')
      .justifyContent(FlexAlign.Center)
    }
    .padding({top:px2vp(this.topRectHeight),bottom:px2vp(this.bottomRectHeight)})
    .width('100%')
    .backgroundColor('#E84026')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }

  @Builder
  Comment() {
    Column() {
      Row() {
        Text(this.newsData.comment||'这篇文章写得好，点赞！')
      }.width('100%')
      .justifyContent(FlexAlign.Start)
      .margin({ bottom:10 })

      Row(){
        Text('【新闻】').margin({left:4}).fontSize(15).fontWeight(FontWeight.Medium)
        Text(this.newsData.title||'新闻标题').fontSize(15).fontWeight(FontWeight.Medium)
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')
      .margin({bottom:16})

      Row(){
        Text(this.time).fontSize(12).fontWeight(FontWeight.Regular).fontColor(Color.Gray)
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')
      .margin({bottom:16})

      Divider().strokeWidth(1)
    }
    .margin({ left: 16,top:16,right:16 })
  }

  @Builder
  Comments() {
    List() {
      ListItem() {
        this.Comment()
      }
    }
  }

  build() {
    NavDestination(){
      Column() {
        this.Title()
        Scroll() {
          this.Comments()
        }
      }
      .width('100%')
    }
    .hideTitleBar(true)
  }
}
