@CustomDialog
@Component
export struct IPreview {
  @Prop urls: string[] = []
  controller: CustomDialogController
  @Prop selectIndex: number = 0

  build() {
    Column() {
      Swiper() {
        ForEach(this.urls, (item: string) => {
          Image(item)
            .onClick(() => {
              this.controller.close()
            })
        })
      }
      .index(this.selectIndex)
      // 隐藏轮播图指示器
      .indicator(false)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}