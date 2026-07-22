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
import { BreakpointSystem, StyleConstants, BreakpointConstants } from '@ohos/common';
import { Live } from '@ohos/live';
import { AllClass, Comment,  NewsContent, PullToRefreshNews } from '@ohos/news';
import { MyComment, Personal, About, Settings } from '@ohos/personal';
import { Vedio, VideoPlayer } from '@ohos/vedio';
import { PageConstants } from '../constants/PageConstants';
import { buttonInfo, ButtonInfoModel } from '../viewmodel/MainPageData';
import { LoginPage } from './LoginPage';
import { VerifyPage } from './VerifyPage';

@Entry
@Component
struct MainPage {
  @StorageProp('currentBreakpoint') currentBreakpoint: string = 'sm';
  @StorageLink('IndexPage') currentPageIndex: number = 0;
  private breakpointSystem = new BreakpointSystem();
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();
  @StorageProp('topRectHeight')topRectHeight:number=0
  @StorageProp('bottomRectHeight')bottomRectHeight:number=0

  aboutToAppear() {
    this.breakpointSystem.register();
  }

  aboutToDisappear() {
    this.breakpointSystem.unregister();
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        Tabs({
          barPosition: this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ? BarPosition.Start :
          BarPosition.End,
          index: this.currentPageIndex
        }) {
          TabContent() {
            PullToRefreshNews()
              .height('100%')
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.HOME_INDEX]))

          TabContent() {
            Vedio()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.VEDIO_INDEX]))

          TabContent() {
            Live()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.LIVE_INDEX]))

          TabContent() {
            Personal()
          }
          .tabBar(this.BottomNavigation(buttonInfo[PageConstants.PERSONAL_INDEX]))
        }
        .barWidth(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG ?
        $r('app.float.bar_width') : StyleConstants.FULL_WIDTH)
        .barHeight(70)
        .vertical(this.currentBreakpoint === BreakpointConstants.BREAKPOINT_LG)
        .scrollable(false)
        .padding({bottom:px2vp(this.bottomRectHeight)})
        .onChange((index: number) => {
          this.currentPageIndex = index;
        })

      }
      .backgroundColor($r('app.color.page_background'))
    }
    .hideTitleBar(true)
    .navDestination(this.pageMap)
    .mode(NavigationMode.Stack)

  }

  @Builder
  pageMap(name: string) {
    if (name === "NewsContent") {
      NewsContent()
    } else if (name === "AllClass") {
      AllClass()
    } else if (name === "Comment") {
      Comment()
    } else if (name === "LoginPage") {
      LoginPage()
    } else if (name === "VerifyPage") {
      VerifyPage()
    } else if (name === "VideoPlayer") {
      VideoPlayer()
    }else if (name === "MyComment") {
      MyComment()
    }else if (name === "PullToRefreshNews") {
      PullToRefreshNews()
    }else if (name === "About") {
      About()
    }else if (name === "Settings") {
      Settings()
    }
  }

  @Builder
  BottomNavigation(button: ButtonInfoModel) {
    Column({ space: PageConstants.BUTTON_SPACE }) {
      Image(this.currentPageIndex === button.index ? button.selectImg : button.img)
        .objectFit(ImageFit.Contain)
        .width($r('app.float.main_image_size'))
        .height($r('app.float.main_image_size'))
      Text(button.title)
        .fontColor(this.currentPageIndex === button.index ? $r('app.color.focus_color') : Color.Black)
        .opacity(this.currentPageIndex === button.index ? StyleConstants.FULL_OPACITY : StyleConstants.SIXTY_OPACITY)
        .fontWeight(StyleConstants.FONT_WEIGHT_FIVE)
        .textAlign(TextAlign.Center)
        .fontSize($r('app.float.micro_font_size'))
    }
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.BOTTOM])
    .width(StyleConstants.FULL_WIDTH)
    .height(StyleConstants.FULL_HEIGHT)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
  }
}
