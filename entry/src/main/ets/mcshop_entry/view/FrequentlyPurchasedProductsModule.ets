import { DataSource, Data, DataSourceStyleAStyleA } from '../viewmodel/FrequentlyPurchasedProductsModuleData'

@Component
export struct FrequentlyPurchasedProductsModule {
  @State minSize: number = 80;
  @State maxSize: number = 180;
  @State fontSize: number = 24;
  @State footerState: DataSource = DataSource.Loading;
  scroller: Scroller = new Scroller();
  dataSource: Data = new Data();
  @Consume('appPathStack') appPathStack: NavPathStack;

  jump(): void {
    this.appPathStack.pushPathByName('EmptyPagePathStack', null);
  }

  @Builder
  itemFoot() {
    Column() {
      if (this.footerState == DataSource.Loading) {
      } else if (this.footerState == DataSource.End) {
        Text(`到底啦...`)
          .fontSize(10)
          .backgroundColor(Color.Red)
          .width(50)
          .height(50)
          .align(Alignment.Center)
          .margin({ top: 2 })
      } else {
        Text(`Footer`)
          .fontSize(10)
          .backgroundColor(Color.Red)
          .width(50)
          .height(50)
          .align(Alignment.Center)
          .margin({ top: 2 })
      }
    }
  }

  build() {
    Column({ space: 2 }) {
      WaterFlow({ footer: this.itemFoot() }) {
        LazyForEach(this.dataSource, (item: DataSourceStyleAStyleA, index: number) => {
          FlowItem() {
            Column() {
              if (item.name) {
                Column() {
                  Image(item.image).width('100%').height('60%').borderRadius(12)
                  Column() {
                    Row() {
                      Text(item.tagName)
                        .backgroundColor('#FCE7C8')
                        .fontColor('#856A4C')
                        .borderRadius('50%')
                        .fontSize(10)
                        .padding(4)
                    }.justifyContent(FlexAlign.Start).padding(10).width('100%')

                    Row() {
                      Text(item.name).fontSize(14)
                    }
                    .justifyContent(FlexAlign.Start)
                    .padding({ left: 10, right: 10 })
                    .margin({ bottom: 5 })
                    .width('100%')

                    Row() {
                      Text(item.desc).fontSize(12).fontColor('#999999')
                    }
                    .justifyContent(FlexAlign.Start)
                    .padding({ left: 10, right: 10 })
                    .margin({ bottom: 5 })
                    .width('100%')

                    Row() {
                      Button(item.buttonName)
                        .height(26)
                        .fontSize(12)
                        .padding({ left: 10, right: 10 })
                        .backgroundColor('#CB2C39')
                        .onClick(() => {
                        })
                    }.justifyContent(FlexAlign.Start).padding({ left: 10, right: 10 }).width('100%')
                  }
                }.backgroundColor(Color.White).height('100%').borderRadius(12)
              } else { // 存在对应的jpg文件才会显示图片
                Image(item.image).width('100%').height('100%').borderRadius(12)
              }
            }.height('100%')
          }.width('100%').height(item.name ? 300 : 240)
        }, (item: string) => item)
      }
      .columnsTemplate("1fr 1fr")
      .columnsGap(10)
      .rowsGap(12)
      .width('92%')
      .onReachEnd( // 触底加载数据
        () => {
          console.info("onReachEnd")
          if (this.dataSource.totalCount() > 200) {
            this.footerState = DataSource.End;
            return;
          }
          setTimeout(() => {
            for (let i = 0; i < 100; i++) {
              this.dataSource.addLastItem();
            }
          }, 1000)
        })
    }
  }
}
