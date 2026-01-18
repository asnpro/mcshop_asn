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
import { CommonConstants } from '../common/CommonConstants';
import {
  DataSource,
  DataSourceStyleAStyleA,
  DataSourceStyleBStyleB
} from '../viewmodel/FoodCategoryNavigationModuleData';

@Component
export struct FoodCategoryNavigationModule {
  @State selectedIndex: number = 0;
  @State currentHeaderText: string = '';
  private scrollerForList: Scroller = new Scroller();
  private orderMenuTable: DataSourceStyleAStyleA[] = new DataSource().dish_menu_table;

  aboutToAppear() {
    if (this.orderMenuTable.length > 0) {
      this.currentHeaderText = this.orderMenuTable[0].getTitle();
    }
  }

  @Builder
  itemHead(text: string) {
    Text(text)
      .fontSize($r('app.integer.title_text_S'))
      .width(CommonConstants.FULL_PERCENT)
      .padding(10)
      .fontWeight(FontWeight.Bold)
  }

  @Builder
  itemFoot(text: string) {
    Text(text)
      .fontSize($r('app.integer.title_text_S'))
      .width(CommonConstants.FULL_PERCENT)
      .padding(10)
  }

  build() {
    Row() {
      Column() {
        ForEach(this.orderMenuTable, (item: DataSourceStyleAStyleA, index: number) => {
          Row() {
            Divider()
              .vertical(true)
              .height(CommonConstants.FULL_PERCENT)
              .strokeWidth(4)
              .position({ left: 0 })
              .visibility(this.selectedIndex === index ? Visibility.Visible : Visibility.Hidden)
              .color($r('app.color.font_emphasize'))

            Text(item.getTitle())
              .height("53vp")
              .fontColor(this.selectedIndex === index ? $r('app.color.font_emphasize') : $r('app.color.font_primary'))
              .textAlign(TextAlign.Center)
              .fontSize($r('app.integer.subtitle_text_S'))
              .onClick(() => {
                this.selectedIndex = index
                this.scrollerForList.scrollToIndex(index)
              })
          }
          .justifyContent(FlexAlign.Center)
          .height('50vp')
          .width(CommonConstants.FULL_PERCENT)
        })
      }
      .borderRadius({
        topRight: $r('sys.float.corner_radius_level8')
      })
      .width('20%')
      .height(CommonConstants.FULL_PERCENT)
      .justifyContent(FlexAlign.Start)

      Stack({ alignContent: Alignment.TopStart }) {
        Column() {
          List({ scroller: this.scrollerForList }) {
            ForEach(this.orderMenuTable, (item: DataSourceStyleAStyleA, index: number) => {
              ListItemGroup({
                header: this.itemHead(item.getTitle())
              }) {
                ForEach(item.getItems(), (orderMenuItem: DataSourceStyleBStyleB) => {
                  ListItem() {
                    OrderMenuItem({ orderMenuItem: orderMenuItem, showSelectButton: true })
                  }
                })
              }
              .onFocus(() => {
                this.selectedIndex = index
                this.currentHeaderText = item.getTitle()
              })
            })
          }
          .onScrollIndex((firstIndex: number) => {
            this.selectedIndex = firstIndex
            if (firstIndex >= 0 && firstIndex < this.orderMenuTable.length) {
              this.currentHeaderText = this.orderMenuTable[firstIndex].getTitle()
            }
          })
          .width('90%')
          .edgeEffect(EdgeEffect.None)
          .scrollBar(BarState.Off)
          .nestedScroll({ scrollForward: NestedScrollMode.PARENT_FIRST, scrollBackward: NestedScrollMode.SELF_FIRST })
        }
        .padding({
          left: "9vp",
          right: "24vp"
        })
        .width('80%')
        .height(CommonConstants.FULL_PERCENT)
        .layoutWeight(1)
        .padding({ top: 5 })


        Text(this.currentHeaderText)
          .fontSize($r('app.integer.title_text_S'))
          .fontWeight(FontWeight.Bold)
          .width('90%')
          .padding(10)
          .backgroundColor($r('app.color.comp_background_primary_trans'))
          .position({ x: "13vp", y: 5 })
      }
    }
    .width(CommonConstants.FULL_PERCENT)
    .padding({
      top: "12vp"
    })
    .borderRadius($r('sys.float.corner_radius_level8'))
    .backgroundColor($r('app.color.comp_background_primary_trans'))
    .margin({ bottom: "10vp" })
  }
}

@Component
export struct OrderMenuItem {
  @Prop orderMenuItem: DataSourceStyleBStyleB;
  @Prop showSelectButton: boolean;
  @State showPop: boolean = false;

  @Builder
  popBuilder(orderMenuItemModel: DataSourceStyleBStyleB) {
    Column() {
      OrderItemPop({ shopMenuItem: orderMenuItemModel });
    }
  }

  build() {
    Row() {

      Image(this.orderMenuItem.getDishImage())
        .width("90vp")
        .aspectRatio(1)
        .borderRadius($r('sys.float.corner_radius_level4'))
      Column() {

        Text(this.orderMenuItem.getDishName())
          .fontSize($r('app.integer.subtitle_text_S'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.font_secondary'))
          .margin({
            bottom: "4vp"
          })

        Text(this.orderMenuItem.getDishTag())
          .fontSize($r('app.integer.body_text_S'))
          .fontWeight(FontWeight.Regular)
          .fontColor($r('app.color.font_tertiary'))
          .margin({
            bottom: "4vp"
          })

        Text(this.orderMenuItem.getDishProfile())
          .fontSize($r('app.integer.caption_text_M'))
          .fontWeight(FontWeight.Regular)
          .fontColor($r('app.color.font_fourth'))
          .margin({
            bottom: "11vp"
          })
        Row() {
          Text("￥")
            .fontColor($r('app.color.font_primary'))
            .fontSize($r('app.integer.body_text_S'))
            .fontWeight(FontWeight.Regular)
            .margin({
              right: "2vp"
            })

          Text(this.orderMenuItem.getDishPrice())
            .fontColor($r('app.color.font_primary'))
            .fontSize($r('app.integer.subtitle_text_L'))
            .fontWeight(FontWeight.Medium)
            .margin({
              right: "5.5vp"
            })
          Text('¥ ' + this.orderMenuItem.getDishOriginalPrice())
            .fontColor($r('app.color.font_secondary'))
            .fontSize($r('app.integer.body_text_S'))
            .fontWeight(FontWeight.Regular)
            .decoration({
              type: TextDecorationType.LineThrough,
              color: $r('app.color.font_secondary')
            })
          Blank()
          Text('+')
            .fontSize($r('app.integer.subtitle_text_M'))
            .fontColor($r('app.color.font_on_primary'))
            .fontWeight(FontWeight.Regular)
            .backgroundColor($r('app.color.font_emphasize'))
            .borderRadius($r('sys.float.corner_radius_level8'))
            .textAlign(TextAlign.Center)
            .width('20vp')
            .height('20vp')
            .visibility(Visibility.Visible)
            .onClick(() => {
              this.showPop = true;
            })
            .bindSheet($$this.showPop, this.popBuilder(this.orderMenuItem), {
              height: SheetSize.FIT_CONTENT,
              backgroundColor: $r('app.color.comp_background_primary_trans'),
              preferType: SheetType.BOTTOM,
              title: {
                title: "选规格"
              },
              maskColor: "#66000000"
            })
        }
        .width(CommonConstants.FULL_PERCENT)
      }
      .padding({
        left: "8vp"
      })
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
    }
    .margin({
      bottom: "12vp"
    })
    .width(CommonConstants.FULL_PERCENT)

  }
}

@Component
export struct OrderItemPop {
  @Prop shopMenuItem: DataSourceStyleBStyleB;

  build() {
    Column() {
      Row() {

        Image(this.shopMenuItem.getDishImage())
          .width("96vp")
          .aspectRatio(1)
        Column() {

          Text(this.shopMenuItem.getDishName())
            .fontSize($r('app.integer.subtitle_text_M'))
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.font_secondary'))
            .margin({
              bottom: "4vp"
            })

          Text(this.shopMenuItem.getDishTag())
            .fontSize($r('app.integer.body_text_S'))
            .fontWeight(FontWeight.Regular)
            .fontColor($r('app.color.font_tertiary'))
            .margin({
              bottom: "4vp"
            })

          Text(this.shopMenuItem.getDishProfile())
            .fontSize($r('app.integer.body_text_S'))
            .fontWeight(FontWeight.Regular)
            .fontColor($r('app.color.font_fourth'))
            .margin({
              bottom: "11vp"
            })

          Row() {
            Text("￥")
              .fontColor($r('app.color.font_primary'))
              .fontSize($r('app.integer.body_text_S'))
              .fontWeight(FontWeight.Regular)
              .margin({
                right: "2vp"
              })

            Text(this.shopMenuItem.getDishPrice())
              .fontSize($r('app.integer.subtitle_text_L'))
              .fontColor($r('app.color.font_primary'))
              .fontWeight(FontWeight.Medium)
              .margin({
                right: "5.5vp"
              })

            Text('¥' + ' ' + this.shopMenuItem.getDishOriginalPrice())
              .fontSize($r('app.integer.body_text_S'))
              .fontColor($r('app.color.font_primary'))
              .fontWeight(FontWeight.Regular)
              .decoration({
                type: TextDecorationType.LineThrough,
                color: $r('app.color.font_secondary')
              })
              .fontColor($r('app.color.font_secondary'))
          }
          .width(CommonConstants.FULL_PERCENT)
        }
        .padding({
          left: "8vp"
        })
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .margin({
        bottom: "16vp"
      })

      Row() {
        Text("数量")
          .fontSize($r('app.integer.body_text_M'))
          .fontColor($r('app.color.font_primary'))
          .fontWeight(FontWeight.Medium)
        Blank()
        Row() {
          Text("-")
            .fontSize($r('app.integer.body_text_S'))
            .fontColor($r('app.color.font_primary'))
            .fontWeight(FontWeight.Regular)
          TextInput({ text: '1' })
            .backgroundColor($r('app.color.comp_background_gray'))
            .width('auto')
            .fontSize($r('app.integer.body_text_S'))
            .fontColor($r('app.color.font_primary'))
            .fontWeight(FontWeight.Regular)
            .padding({
              top: "1vp",
              bottom: "1vp",
              right: "9vp",
              left: "9vp"
            })
            .height("18vp")
            .borderRadius(0)
            .margin({
              left: "4vp",
              right: "4vp"
            })
          Text("+")
            .fontSize($r('app.integer.body_text_S'))
            .fontColor($r('app.color.font_primary'))
            .fontWeight(FontWeight.Regular)
        }
      }
      .width(CommonConstants.FULL_PERCENT)
      .margin({
        bottom: "16vp"
      })

      Column() {
        Text("口味")
          .fontColor($r('app.color.font_primary'))
          .fontSize($r('app.integer.body_text_M'))
          .fontWeight(FontWeight.Medium)
          .alignSelf(ItemAlign.Start)
          .margin({
            bottom: "8vp"
          })
        Row() {
          Text("少糖")
            .width('24%')
            .fontSize($r('app.integer.body_text_S'))
            .fontColor($r('app.color.font_primary'))
            .fontWeight(FontWeight.Regular)
            .height("34vp")
            .textAlign(TextAlign.Center)
            .borderColor($r('app.color.comp_background_gray_dark'))
            .borderWidth(1)
            .borderRadius($r('sys.float.corner_radius_level4'))
        }
        .width(CommonConstants.FULL_PERCENT)
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .margin({
        bottom: "16vp"
      })

      Text("选好了")
        .fontColor($r('app.color.font_on_primary'))
        .fontWeight(FontWeight.Bold)
        .fontSize($r('app.integer.body_text_M'))
        .textAlign(TextAlign.Center)
        .width(CommonConstants.FULL_PERCENT)
        .backgroundColor($r('app.color.comp_background_emphasize'))
        .borderRadius($r('sys.float.corner_radius_level8'))
        .height("38vp")
    }
    .padding({
      left: "16vp",
      right: "16vp",
      bottom: "16vp"
    })
  }
}