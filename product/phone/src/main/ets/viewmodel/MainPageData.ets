/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License,Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

export class ButtonInfoModel {
  index: number = 0;
  img: Resource = $r('app.media.startIcon');
  selectImg: Resource = $r('app.media.startIcon');
  title: Resource = $r('app.string.news');
}

const buttonInfo: ButtonInfoModel[] = [
  {
    index: 0,
    img: $r('app.media.ic_home_normal'),
    selectImg: $r('app.media.ic_home_focus'),
    title: $r('app.string.news')
  },
  {
    index: 1,
    img: $r('app.media.video'),
    selectImg: $r('app.media.ic_video'),
    title: $r('app.string.vedio')
  },
  {
  index: 2,
  img: $r('app.media.live'),
  selectImg: $r('app.media.ic_live'),
  title: $r('app.string.live')
  },
  {
    index: 3,
    img: $r('app.media.ic_personal_normal'),
    selectImg: $r('app.media.ic_personal_focus'),
    title: $r('app.string.personal')
  }
]

export { buttonInfo }