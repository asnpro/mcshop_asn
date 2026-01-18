import { BrandSelectorModule } from '../view/BrandSelectorModule';
import { CategoryScrollModule } from '../view/CategoryScrollModule';
import { FoodCategoryNavigationModule } from '../view/FoodCategoryNavigationModule';

@Component
export struct OrderPage {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        BrandSelectorModule()
        CategoryScrollModule()
        FoodCategoryNavigationModule()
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
