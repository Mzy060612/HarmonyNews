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

/**
 * Common constants for all features.
 */
export class CommonConstants {
  /**
   * Duration of prompt.
   */
  DURATION: number = 3000;

  /**
   * The fruit name tag.
   */
  FRUIT_FLAG: number = 0;

  /**
   * The fruit number tag.
   */
  NUMBER_FLAG: number = 1;

  /**
   * The tag is used to print log.
   */
  TAG = '[PreferenceModel]';

  /**
   * The key value of the data store.
   */
  KEY_NAME = 'newsData';

  /**
   * The name of the data store.
   */
  PREFERENCES_NAME = 'newsData.db';
  /**
   * Full percent.
   */
  public static readonly FULL_PERCENT: string = '100%';

  /**
   * Ninety percent.
   */
  public static readonly NINETY_PERCENT: string = '90%';

  /**
   * Common zero.
   */
  public static readonly ZERO: number = 0;

  /**
   * Search button text.
   */
  public static readonly SEARCH_BUTTON_TEXT: string = '搜索';

  /**
   * Get positioning.
   */
  public static readonly GET_POSITIONING: string = '获取定位';

  /**
   * Font weight 500.
   */
  public static readonly FONT_WEIGHT_500: number = 500;

  /**
   * Font weight 400.
   */
  public static readonly FONT_WEIGHT_400: number = 400;

  /**
   * Maximum number of lines of text.
   */
  public static readonly MAX_LINES: number = 3;

  /**
   * Indicates the maximum number of addresses returned by reverse geocoding query..
   */
  public static readonly MAX_ITEMS: number = 1;

  /**
   * Layout weight.
   */
  public static readonly LAYOUT_WEIGHT: number = 1;

  /**
   * ListItem space.
   */
  public static readonly LIST_ITEM_SPACE: number = 14;

  /**
   * List space.
   */
  public static readonly LIST_SPACE: number = 3;

  /**
   * AlphabetIndexer itemSize.
   */
  public static readonly ITEM_SIZE: number = 20;

  /**
   * Text opacity.
   */
  public static readonly TEXT_OPACITY: number[] = [1, 0.4, 0.6, 0.05];

  /**
   * Device types.
   */
  public static readonly DEVICE_TYPES: string[] = ['2in1', 'tablet'];

  /**
   * Tab bar height for sm and md.
   */
  public static readonly TAB_BAR_HEIGHT: number = 35;

  /**
   * Bottom rect height.
   */
  public static readonly BOTTOM_RECT_HEIGHT: number = 24;

  /**
   * Grid horizontal gutter
   */
  public static readonly GRID_HORIZONTAL_GUTTER: string[] = ['24vp', '32vp'];

  /**
   * Grid vertical gutter
   */
  public static readonly GRID_VERTICAL_GUTTER: string[] = ['4vp', '16vp'];

  /**
   * Tab bar options.
   */
  public static readonly TAB_BAR_OPTIONS: string[] = ['首页', '关注', '我的'];
}

export default new CommonConstants();