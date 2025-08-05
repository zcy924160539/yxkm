import { router } from '@kit.ArkUI';

// 标题栏组件
@Component
export struct INavBar {
  @Prop title: string = ''
  @Prop showBackIcon: boolean = true
  @Prop backIcon: ResourceStr = $r('app.media.ic_btn_nav_back')
  rightText: string = ''

  build() {
    Stack({ alignContent: Alignment.Start }) {
      Row() {
        if (this.title) {
          Text(this.title)
            .fontColor($r('app.color.text_primary'))
            .fontSize(18)
            .fontWeight(600)
        }
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)

      if (this.rightText) {
        Row() {
          Text('取消任务')
        }
        .width('100%')
        .justifyContent(FlexAlign.End)
      }

      if (this.showBackIcon) {
        Image(this.backIcon)
          .width(44)// 宽高比
          .aspectRatio(1)
          .onClick(() => {
            router.back()
          })
      }
    }
    .width('100%')
    .height(50)
    .padding(10)
    .backgroundColor($r('app.color.white'))
  }
}