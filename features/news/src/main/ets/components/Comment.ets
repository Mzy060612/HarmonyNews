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
import { NewsData, PreferenceModel, StyleConstants } from '@ohos/common';
import dayjs from 'dayjs';

@Entry
@Component
export struct Comment {
  @State message: string = 'Hello World';
  @StorageProp('userAccount') userAccount: string = '';
  @State newsData: NewsData = new NewsData();
  perference = new PreferenceModel()
  @Consume('pageStack') pageStack: NavPathStack;

  async aboutToAppear() {
    await this.perference.getPreferencesFromStorage();
    this.perference.getNewsData().then((resultData: NewsData) => {
      if (resultData) {
        this.newsData = resultData;
      }
    });
  }

  dayjs(): string {
    let time: string = dayjs().format("YYYY-MM-DD HH:mm:ss")
    return time
  }

  @Builder
  Title() {
    Row() {
      Row() {
        Image($r('app.media.chevron_backward')).width(9).height(16)
          .margin({ left: 30, top: 48, bottom: 18})
          .onClick(() => {
            this.pageStack.pop()
          })
      }.justifyContent(FlexAlign.Start)
      .width('10%')

      Row() {
        Text('评论列表').margin({
          top: 48,
          bottom: 18
        })
          .fontColor(Color.White)
          .fontSize(16)
       }
       .width('75%')
       .justifyContent(FlexAlign.Center)
    }
    .width('100%')
    .backgroundColor('#E84026')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP])
  }

  @Builder
  AllComment() {
    List() {
      ListItem() {
        Row() {
          Column() {
            Image($r('app.media.ic_person'))
              .width(48)
              .height(48)
              .borderRadius('24vp')
          }
          .margin({ left:16,top:16,bottom:40,right:10 })

          Column() {
            Row() {
              Text(this.userAccount || '网民')
                .fontSize(14)
                .margin({bottom:8})
                .textAlign(TextAlign.Start)
                .height(20)
            }
            .width(StyleConstants.FULL_WIDTH)
            .justifyContent(FlexAlign.Start)

            TextArea({ text: this.newsData.comment||'这篇文章写得好' }).fontSize(14).borderRadius(12)
              .backgroundColor(Color.Transparent).padding({left:0})

            Flex({justifyContent:FlexAlign.SpaceBetween}) {
              Row(){
                Text('5分钟前').margin({right:16}).fontColor(Color.Gray)
                Text('南京').fontColor(Color.Gray)
              }
              .width('50%')

              Row(){
                Image($r('app.media.ellipsis_message')).width(15).height(13).margin({right:10})
                Text('回复')
              }
              .width('40%')
            }
          }
          .height(80)
        }
      }
    }
    .margin({ top: 8,bottom:16 })
  }

  build() {
    NavDestination() {
      Column() {
        this.Title()
        Divider().strokeWidth(1)

        Scroll() {
          this.AllComment()
        }
      }
      .width(StyleConstants.FULL_WIDTH)
    }
    .hideTitleBar(true)
  }
}
