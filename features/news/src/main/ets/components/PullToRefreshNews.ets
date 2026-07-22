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
import { util } from '@kit.ArkTS';
import { PullToRefresh } from '@ohos/pulltorefresh/index';
import { BreakpointConstants } from '@ohos/common';
import { CommonConstants } from '@ohos/common';
import { BreakpointType } from '@ohos/common';
import { ViewData } from '@ohos/common';
import { NewsDataSource } from '@ohos/common';
import { window } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';

const NEWS_TITLE_MAX_LINES: number = 1;
const NEWS_TITLE_TEXT_FONT_WEIGHT: number = 500;
const NEWS_CONTENT_MAX_LINES: number = 2;
const NEWS_TIME_MAX_LINES: number = 1;
const NEWS_RESOLVE_SUCCESS: string = '刷新成功';
const NEWS_MOCK_DATA_COUNT: number = 8;
const MOCK_DATA_FILE_ONE_DIR: string = 'mockDataOne.json';
const MOCK_DATA_FILE_TWO_DIR: string = 'mockDataTwo.json';
const NEWS_REFRESH_TIME: number = 1000;
const swiperImage: Resource[] = [
  $r('app.media.ic_picture'),
  $r('app.media.ic_fengjing_01'),
  $r('app.media.ic_fengjing_02')
]

@Entry
@Preview
@Component
export struct PullToRefreshNews {
  @State newsData: NewsDataSource = new NewsDataSource();
  @State firstIndex: number = 0;
  @StorageLink('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_LG;
  private mockFlag: boolean = true;
  private scroller: Scroller = new Scroller();
  readonly ANIMATION_DURATION: number = 500;
  readonly SWITCH_BUTTON: number = 3;
  private step: number = 6
  private loop: number = Number.POSITIVE_INFINITY
  private fromStart: boolean = true
  @State marqueeText: string = "重要新闻：官方发布重要消息...重要新闻：官方发布重要消息...重要新闻：官方发布重要消息..."
  @State src: string = ''
  searchSwiper: string[] = ['科技强xx省', '两会', '文化强xx省', '党校学习']
  @Consume('pageStack') pageStack: NavPathStack;
  classify: string[] = ['头条', '体育', '时政', '经济', '文化', '民生', '社会']
  @State titleIndex: number = 0;
  @StorageProp('topRectHeight')topRectHeight:number=0
  @StorageProp('bottomRectHeight')bottomRectHeight:number=0

  aboutToAppear() {
    let windowClass: window.Window | undefined = undefined;
    try {

      window.getLastWindow(getContext(), (err: BusinessError, data) => {
        const errCode: number = err.code;
        if (errCode) {
          return;
        }
        windowClass = data;
        windowClass.on('keyboardHeightChange', (data) => {
          AppStorage.setOrCreate('keyboardHeight', data);
        });
        windowClass.setWindowLayoutFullScreen(true).then(() => {
        }).catch((e: BusinessError) => {
        })
      });
    } catch (exception) {
    }

    let newsModelMockData: ViewData[] = getNews(MOCK_DATA_FILE_ONE_DIR);
    for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
      this.newsData.pushData(newsModelMockData[j]);
    }
  }

  @Builder
  Title() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Text('华为日报')
        .height(28)
        .width(88)
        .fontColor('#FFFFFF')
        .fontSize(20)
        .fontWeight(Color.Black)
        .margin({left:14})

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
      .margin({left:14,right:16})

      Image($r('app.media.scan'))
        .height(24)
        .width(24)
        .margin({right:18})
    }
    .padding({top:px2vp(this.topRectHeight)})
    .backgroundColor('#E84026')
    .height(88)

    Column() {
      this.Classify()
      this.noticeTitle()
    }
    .width('100%')
  }

  @Builder
  Classify() {
    Flex({ justifyContent: FlexAlign.SpaceBetween }) {
      ForEach(this.classify, (item: string, index?: number) => {
        Text(item)
          .width(28)
          .height(20)
          .fontSize(14)
          .fontFamily('鸿蒙黑体')
          .fontWeight('bold')
          .lineHeight(20)
          .opacity(this.titleIndex === index ? 1 : 0.8)
          .fontColor(this.titleIndex === index ? Color.Red : Color.Black)
          .margin({ left: 16, bottom: 8, top: 8 })
          .onClick(() => {
            if (index !== undefined) {
              this.titleIndex = index;
            }
          })
      }, (item: string) => JSON.stringify(item))

      Row() {
        Image($r('app.media.ic_plus'))
          .width(16)
          .height(16)
          .margin(10)
      }
      .shadow(ShadowStyle.OUTER_DEFAULT_MD)
      .width(36)
      .height(36)
      .onClick(() => {
        this.pageStack.pushPathByName("AllClass", null)
      })
    }
    .backgroundColor('#F1F3F5')
    .width('100%')
    .height(36)
  }

  @Builder
  noticeTitle() {
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center }) {
      Text('●').width('5%').margin({ left: 16 })
      Marquee({
        start: true,
        step: this.step,
        loop: this.loop,
        fromStart: this.fromStart,
        src: this.marqueeText + this.src
      })
        .width('90%')
        .margin({ left: 16, right: 16 })
    }.width('100%')
    .margin({ top: 16, bottom: 8 })
    .height(20)
  }

  @Builder
  CustomSwiper() {
    Swiper() {
      ForEach(swiperImage, (item: string) => {
        Image(item)
          .aspectRatio(2.25)
          .borderRadius('8px')
          .backgroundColor(Color.White)
      }, (item: string) => JSON.stringify(item))
    }
    .margin({ right: 16, left: 16, top: 4 })
  }

  @Builder
  FastNews() {
    Flex({ direction: FlexDirection.Row, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start }) {
      Text('快讯')
        .height(20)
        .width(32)
        .fontColor(Color.Red)
        .fontFamily('鸿蒙黑体')
        .fontSize(16)
        .margin({ left: 16 })

      Swiper() {
        ForEach(this.searchSwiper, (item: string) => {
          Column() {
            Text(item)
              .height(20)
              .fontSize(14)
              .fontColor(Color.Black)
              .margin({ bottom: 14, top: 14, left: 16 })
          }
          .alignItems(HorizontalAlign.Center)
          .justifyContent(FlexAlign.Center)
        }, (item: string) => JSON.stringify(item))
      }
      .autoPlay(true)
      .loop(true)
      .vertical(true)
      .indicator(false)
    }
    .height(48)
    .margin({
      top: 16,
      right: 16,
      left: 16
    })
    .backgroundColor('#F1F3F5')
    .borderRadius(8)
  }

  build() {
    NavDestination() {
      Flex({ direction: FlexDirection.Column }) {
        this.Title()
        PullToRefresh({
          data: $newsData,
          scroller: this.scroller,
          customList: () => {
            this.getListView();
          },
          onRefresh: () => {
            return new Promise<string>((resolve, reject) => {
              setTimeout(() => {
                this.newsData.clear();
                let newsModelMockData: ViewData[] = [];
                if (this.mockFlag) {
                  newsModelMockData = getNews(MOCK_DATA_FILE_TWO_DIR);
                } else {
                  newsModelMockData = getNews(MOCK_DATA_FILE_ONE_DIR);
                }
                this.mockFlag = !this.mockFlag;
                for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
                  this.newsData.pushData(newsModelMockData[j]);
                }
                resolve(NEWS_RESOLVE_SUCCESS);
              }, NEWS_REFRESH_TIME);
            });
          },
          onLoadMore: () => {
            return new Promise<string>((resolve, reject) => {
              setTimeout(() => {
                let newsModelMockData: ViewData[] = getNews(MOCK_DATA_FILE_ONE_DIR);
                for (let j = CommonConstants.ZERO; j < NEWS_MOCK_DATA_COUNT; j++) {
                  this.newsData.pushData(newsModelMockData[j]);
                }
                resolve(NEWS_RESOLVE_SUCCESS);
              }, NEWS_REFRESH_TIME);
            });
          },
          customLoad: null,
          customRefresh: null,
        })// 设置下拉高度
          .height(1)
          .flexGrow(1)
          .flexShrink(1)
          .flexBasis(1)
      }
      .height('100%')

    }
    .hideTitleBar(true)
  }

  @Builder
  private getListView() {
    Stack({ alignContent: Alignment.BottomEnd }) {
      List({ space: CommonConstants.LIST_SPACE, scroller: this.scroller }) {
        this.CustomSwiper()
        this.FastNews()
        LazyForEach(this.newsData, (item: ViewData) => {
          ListItem() {
            newsItem({
              newsTitle: item.newsTitle,
              newsContent: item.newsContent,
              newsTime: item.newsTime,
              newsImage: item.newsImage
            })
              .onClick(() => {
                this.pageStack.pushPathByName("NewsContent", null)
              })
          }
          .backgroundColor($r('app.color.listViewColor'))
          .margin({
            bottom: $r('app.string.news_list_margin_bottom'),
            left: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
              $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
            right: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
              $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
          })
          .borderRadius($r('app.integer.news_list_border_radius'))
        }, (item: ViewData, index?: number) => JSON.stringify(item) + index);
      }
      .onScrollIndex((first: number) => {
        this.firstIndex = first;
      })
      .width($r('app.string.news_List_width'))
      .backgroundColor(Color.White)
      .edgeEffect(EdgeEffect.None)

      Row() {
        Image($r('app.media.ic_public_backtotop'))
          .width($r('app.integer.back_top_img_size'))
          .height($r('app.integer.back_top_img_size'))
          .opacity($r('app.float.jump_button_opacity'))
      }
      .onClick(() => {
        if (this.firstIndex >= this.SWITCH_BUTTON) {
          this.scroller.scrollTo({
            xOffset: CommonConstants.ZERO,
            yOffset: CommonConstants.ZERO,
            animation: { duration: this.ANIMATION_DURATION, curve: Curve.LinearOutSlowIn }
          });
        }
      })
      .visibility(this.firstIndex >= this.SWITCH_BUTTON ? Visibility.Visible : Visibility.None)
      .justifyContent(FlexAlign.Center)
      .width($r('app.integer.back_top_img_background_size'))
      .height($r('app.integer.back_top_img_background_size'))
      .backgroundColor($r("app.color.tab_sel_color"))
      .borderRadius($r('app.integer.back_top_bag_radius'))
      .margin({
        right: new BreakpointType($r('app.float.page_col_padding_sm'), $r('app.float.page_col_padding_md'),
          $r('app.float.page_col_padding_lg')).getValue(this.currentBreakpoint),
        bottom: 70
      })
    }

    .height('100%')
    .margin({ bottom: '20vp' })
  }

  aboutToDisappear() {
    this.newsData.clear();
  }
}

@Component
struct newsItem {
  @StorageLink('currentBreakpoint') currentBreakpoint: string = BreakpointConstants.BREAKPOINT_LG;
  private newsTitle: string | Resource = '';
  private newsContent: string | Resource = '';
  private newsTime: string | Resource = '';
  private newsImage: string | Resource = '';

  build() {
    Column() {
      Row() {
        Column() {
          Row() {
            Image($r('app.media.news'))
              .width('45vp')
              .height('25vp')
              .objectFit(ImageFit.ScaleDown)
              .margin({ right: 8 })
            Text(this.newsTitle)
              .fontSize($r('app.integer.news_title_text_font_size'))
              .fontColor($r('app.color.news_title_fontColor'))
              .layoutWeight(CommonConstants.LAYOUT_WEIGHT)
              .maxLines(NEWS_TITLE_MAX_LINES)
              .textOverflow({ overflow: TextOverflow.Ellipsis })
              .fontWeight(NEWS_TITLE_TEXT_FONT_WEIGHT)
          }
          .alignItems(VerticalAlign.Center)
          .height(20)
          .width($r('app.string.news_List_width'))
          .margin({ top: 16 })

          Row() {
            Text(this.newsContent)
              .fontSize($r('app.integer.news_content_font_size'))
              .lineHeight($r('app.integer.news_content_font_line_height'))
              .fontColor($r('app.color.news_content_fontColor'))
              .width($r('app.string.news_List_width'))
              .maxLines(NEWS_CONTENT_MAX_LINES)
              .margin({ top: 10 })
              .textOverflow({ overflow: TextOverflow.Ellipsis })
          }
          .height(40)
          .layoutWeight(CommonConstants.LAYOUT_WEIGHT)
          .alignItems(VerticalAlign.Top)

          Text(this.newsTime)
            .fontWeight(FontWeight.Regular)
            .fontSize(12)
            .height(16)
            .textAlign(TextAlign.Start)
            .maxLines(NEWS_TIME_MAX_LINES)
            .margin({
              top: 8,
              bottom: 15
            })
            .textOverflow({ overflow: TextOverflow.None })

        }
        .margin({ right: $r('app.string.news_column_margin') })
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(CommonConstants.LAYOUT_WEIGHT)

        if (this.newsImage !== '') {
          Image($rawfile(`${this.newsImage}`))
            .height(68)
            .width(110)
            .borderRadius(4)
            .margin({
              top: "15vp",
              bottom: 41
            })
        }
      }

      Divider().backgroundColor(' #0000001A ').vertical(false).width($r('app.string.news_List_width'))
    }
    .height($r('app.string.news_item_height'))
  }
}

class JsonNewsList {
  public newsList: ViewData[] = [];
}

class JsonNewsData {
  private jsonFileDir: string = '';

  constructor(jsonFileDir: string) {
    this.jsonFileDir = jsonFileDir;
  }

  getNewsData(): Array<ViewData> {
    let value = getContext().resourceManager.getRawFileContentSync(this.jsonFileDir);
    let textDecoder = util.TextDecoder.create('utf-8', {
      ignoreBOM: true
    });
    let textDecoderResult = textDecoder.decodeWithStream(new Uint8Array(value.buffer));
    let jsonObj: JsonNewsList = JSON.parse(textDecoderResult) as JsonNewsList;
    let newsModelBuckets: ViewData[] = [];
    let newsModelObj = jsonObj.newsList;
    for (let i = CommonConstants.ZERO; i < newsModelObj.length; i++) {
      let contactTemp = new ViewData(newsModelObj[i].newsId, newsModelObj[i].newsTitle,
        newsModelObj[i].newsContent, newsModelObj[i].newsTime, newsModelObj[i].newsImage);
      newsModelBuckets.push(contactTemp);
    }
    return newsModelBuckets;
  }
}

function getNews(mockFileDir: string): Array<ViewData> {
  let jsonObj: JsonNewsData = new JsonNewsData(mockFileDir);
  let newsModelMockData: ViewData[] = jsonObj.getNewsData();
  return newsModelMockData;
}
