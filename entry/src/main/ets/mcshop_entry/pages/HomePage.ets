import { BrandLocationSearchModule } from '../view/BrandLocationSearchModule';
import { QuickOrderModule } from '../view/QuickOrderModule';
import { PromotionCarouselModule } from '../view/PromotionCarouselModule';
import { SmartRecommendationModule } from '../view/SmartRecommendationModule';
import { FrequentlyPurchasedProductsModule } from '../view/FrequentlyPurchasedProductsModule';

@Component
export struct HomePage {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        BrandLocationSearchModule()
        QuickOrderModule()
        PromotionCarouselModule()
        SmartRecommendationModule()
        FrequentlyPurchasedProductsModule()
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
