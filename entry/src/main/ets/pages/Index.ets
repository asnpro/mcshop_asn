
// 在文件顶部导入路由模块
import { router } from '@kit.ArkUI';

@Entry
@Component
struct Index {
  message: string = 'Hello World'

  build() {
    Row() {
      Column() {
        // 添加跳转按钮
        Button('跳转到mcshop')
          .width('50%')
          .height(50)
          .margin(10)
          .onClick(() => {
            // 执行路由跳转
            router.pushUrl({
              url: 'mcshop_entry/Index'
            }).catch(() => {
              // TODO: Implement error handling.
            });
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}