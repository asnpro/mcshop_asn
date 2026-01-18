import { OrderStatusFilterModule } from '../view/OrderStatusFilterModule';
import { OrderHistoryModule } from '../view/OrderHistoryModule';

@Component
export struct OrderHistoryPage {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        OrderStatusFilterModule()
        OrderHistoryModule()
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .scrollable(ScrollDirection.Vertical)
    .scrollBar(BarState.Off)
    .width('100%')
    .align(Alignment.Top)
    .backgroundColor($r('app.color.page_bg_color'))
  }
}
