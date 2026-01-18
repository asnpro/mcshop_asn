/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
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

import { router, SegmentButton, SegmentButtonOptions } from '@kit.ArkUI';
import { SegmentButtonItemTuple } from '@ohos.arkui.advanced.SegmentButton';
import { CommonConstants } from '../common/CommonConstants';

@Component
export struct BrandSelectorModule {
  @State storeName: string = "当前店铺"
  @State storeDistance: string = "500米"
  @State noticeList: string[] = ['今日特惠：满30减5', '营业时间：9:00-22:00'];
  @State singleSelectCapsuleOptions: SegmentButtonOptions = SegmentButtonOptions.capsule({
    buttons: [{ text: '自取' }, { text: '外卖' }] as SegmentButtonItemTuple,
    multiply: false,
    backgroundBlurStyle: BlurStyle.BACKGROUND_THICK
  })
  @State singleSelectCapsuleSelectedIndexes: number[] = [0]
  @Consume('appPathStack') appPathStack: NavPathStack;

  jump(): void {
    this.appPathStack.pushPathByName('EmptyPagePathStack', null);
  }

  build() {
    Column() {
      Row() {
        Column() {
          /**
           * TODO:
           * please modify it according to the actual situation.
           * modify {@link MallInfoDisplayModule1#storeName}
           */
          Text(this.storeName)
            .fontSize($r('app.integer.subtitle_text_L'))
            .fontWeight(FontWeight.Bold)
            .onClick(() => {
              this.jump()
            })
          /**
           * TODO:
           * please modify it according to the actual situation.
           * modify {@link MallInfoDisplayModule1#storeDistance}
           */
          Text(this.storeDistance)
            .fontSize($r('app.integer.body_text_S'))
            .fontColor(Color.Gray)
        }
        .width('50%')
        .alignItems(HorizontalAlign.Start)
        .justifyContent(FlexAlign.End)

        /**
         * TODO:
         * please modify it according to the actual situation.
         * modify {@link MallInfoDisplayModule1#singleSelectCapsuleOptions}
         */
        SegmentButton({
          options: this.singleSelectCapsuleOptions,
          selectedIndexes: $singleSelectCapsuleSelectedIndexes
        })
          .width(90)
      }
      .margin({ bottom: 8, top: 10 })
      .width('92%')
      .justifyContent(FlexAlign.SpaceBetween)
      .alignItems(VerticalAlign.Top)

      Swiper() {
        /**
         * TODO:
         * please modify it according to the actual situation.
         * modify {@link MallInfoDisplayModule1#noticeList}
         */
        ForEach(this.noticeList, (item: string, index: number) => {
          Text(item)
            .fontSize($r('app.integer.subtitle_text_S'))
            .fontColor(Color.Gray)
        }, (item: string) => JSON.stringify(item))
      }
      .width('92%')
      .cachedCount(2)
      .autoPlay(true)
      .interval(5000)
      .duration(1000)
      .indicator(false)
      .vertical(true)
      .margin({ bottom: 10 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Center)
    .backgroundColor($r('app.color.comp_background_primary'))
  }
}