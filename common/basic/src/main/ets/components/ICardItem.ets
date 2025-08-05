@Component
export struct ICardItem {
  // 左侧文本
  leftText: string = ''
  // 控制是否显示右侧图标
  showRightIcon: boolean = true
  // 右侧图标资源
  rightIcon: ResourceStr = $r('app.media.ic_btn_more')
  // 控制是否显示底边框
  showBottomBorder: boolean = true
  // 右侧文本
  @Prop rightText: string = ''
  // 右侧区域点击事件
  onRightClick: () => void = () => {}

  build() {
    Row() {
      Text(this.leftText)
        .fontSize(16)
        .fontWeight(400)
        .fontColor($r('app.color.text_primary'))
      Row() {
        if (this.rightText) {
          Text(this.rightText)
            .fontSize(14)
            .fontWeight(400)
            .fontColor($r('app.color.text_secondary'))
            .margin({ right: 5 })
        }
        if (this.showRightIcon) {
          Image(this.rightIcon)
            .width(24)
            .height(24)
        }
      }
      .onClick(this.onRightClick)
    }
    .width('100%')
    .height(60)
    .justifyContent(FlexAlign.SpaceBetween)
    .border({
      width: {
        bottom: this.showBottomBorder ? 1 : 0
      },
      color: $r('app.color.background_divider')
    })
  }
}