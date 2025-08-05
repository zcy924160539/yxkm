@Component
export struct IToggleCard {
  @State title: string = '基本信息'
  // true展开，false折叠
  @State toggleCard: boolean = false

  @BuilderParam CardContent: () => void


  build() {
    Column() {
      Row() {
        Text(this.title)
          .fontSize(16)
          .fontWeight(600)
          .fontColor($r('app.color.text_primary'))
        Image(this.toggleCard ? $r('app.media.ic_btn_cut') : $r('app.media.ic_btn_add'))
          .width(24)
          .height(24)
          .aspectRatio(1)
          .onClick(() => {
            animateTo({
              duration: 300
            }, () => {
              this.toggleCard = !this.toggleCard
            })
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)

      if (this.toggleCard && this.CardContent) {
        this.CardContent()
      }
    }
    .backgroundColor($r('app.color.white'))
    .padding(18)
    .borderRadius(10)
    .margin({
      top: 10,
      left: 18,
      right: 18
    })
  }
}