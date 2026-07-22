/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { VideoModel,CommonDataSource } from '@ohos/common';
@Entry
@Component
export struct Service {
  @State message: string = 'Hello World'
  private titleSource:string[]=['榜单','矩阵','推荐']
  private dataSource = new CommonDataSource<VideoModel>([])
  private healthSource = new CommonDataSource<VideoModel>([])

  aboutToAppear(): void {
    for (let index = 0; index < 16; index++) {
      this.dataSource.pushData({} as VideoModel)
    }

    for (let index = 0; index < 3; index++) {
      this.healthSource.pushData({} as VideoModel)
    }
  }

  @Builder
  Fusion() {
    Column() {
      Image($r('app.media.startIcon'))
        .width('40vp')
      Text('社区融')
        .fontSize(14)
    }
    .margin({left:'4vp'})
  }

  @Builder
  Law() {
    Column() {
      Image($r('app.media.startIcon'))
        .width('40vp')
      Text('法治融')
        .fontSize(14)
    }
    .margin({left:'4vp'})
  }

  @Builder
  Healthy() {
    Column() {
      Image($r('app.media.startIcon'))
        .width('40vp')
      Text('健康融')
        .fontSize(14)
    }
    .margin({left:8,right:'16vp'})
  }

  @Builder
  Service() {
    Tabs() {
      TabContent() {
        Scroll(){
          Column() {
            Image($r('app.media.preview')).width('95%')
              .margin({ top: '6vp', bottom: '18vp'})

            Row() {
              Divider()
                .vertical(true)
                .height(22)
                .color(Color.Blue)
                .opacity(2)
                .margin({ left: 8, right: 8,bottom:8 })
                .strokeWidth(4)
              Text('融合共建')
            }
            .justifyContent(FlexAlign.Start)
            .width('100%')

            List() {
              LazyForEach(this.dataSource,(item:VideoModel)=>{
                ListItem() {
                  this.Fusion()
                }
              },(item: VideoModel) => JSON.stringify(item))
            }
            .listDirection(Axis.Horizontal)
            .height('80vp')
            .scrollBar(BarState.Off)

            this.Matrix()

            this.SocialFusion()

            this.LawFusion()

            this.Health()

          }
          .width('100%')
        }
        .scrollBar(BarState.Off)
      }
      .tabBar('党媒云')
    }
  }

  @Builder
  Matrix(){
    Flex({justifyContent:FlexAlign.Center}){
      Row(){
        ForEach(this.titleSource,(item:string)=>{
          if (item==='矩阵') {
            Text(item)
              .fontColor(Color.Blue)
              .margin({left:'8vp'})
          }
          else {
            Text(item)
              .fontColor(Color.Black)
              .margin({left:'8vp'})
          }
        },(item:string)=>item)
      }
    }
    .width('100%')
  }


  @Builder
  SocialFusion(){
    Column(){
      Row() {
        Divider()
          .vertical(true)
          .height(22)
          .color(Color.Blue)
          .opacity(2)
          .margin({ left: 8, right: 8,bottom:8 })
          .strokeWidth(4)
        Text('社区融')
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')

      Grid(){
        LazyForEach(this.dataSource,(item:VideoModel)=>{
          GridItem() {
            this.Fusion()
          }
          .height('80.00vp')
        },(item: VideoModel) => JSON.stringify(item))
      }
      //.rowsTemplate('1fr 1fr')
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
    .width('100%')
  }

  @Builder
  LawFusion(){
    Column(){
      Row() {
        Divider()
          .vertical(true)
          .height(22)
          .color(Color.Blue)
          .opacity(2)
          .margin({ left: 8, right: 8,bottom:8 })
          .strokeWidth(4)
        Text('法治融')
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')

      Grid(){
        LazyForEach(this.dataSource,(item:VideoModel)=>{
          GridItem() {
            this.Law()
          }
          .height('80.00vp')
        },(item: VideoModel) => JSON.stringify(item))
      }
      //.rowsTemplate('1fr 1fr')
      .columnsTemplate('1fr 1fr 1fr 1fr')
    }
    .width('100%')
  }

  @Builder
  Health(){
    Column(){
      Row() {
        Divider()
          .vertical(true)
          .height(22)
          .color(Color.Blue)
          .opacity(2)
          .margin({ left: 8, right: 8,bottom:8 })
          .strokeWidth(4)
        Text('健康融')
      }
      .justifyContent(FlexAlign.Start)
      .width('100%')

      Row(){
        List() {
          LazyForEach(this.healthSource,(item:VideoModel)=>{
            ListItem() {
              this.Healthy()
            }
          },(item: VideoModel) => JSON.stringify(item))
        }
        .listDirection(Axis.Horizontal)
        .height('80vp')
        .scrollBar(BarState.Off)
      }
      .width('100%')
      .justifyContent(FlexAlign.Start)
    }
  }



  build() {
    Row() {
      Column() {
        this.Service()
      }
      .width('100%')
    }
    .height('100%')
  }
}