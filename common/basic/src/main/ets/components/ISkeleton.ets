@Preview
@Component
export struct ISkeleton {
  @State showAvatar: boolean = true
  @State count: number = 4
  @State currentColor: string = '#f3f4f5'
  @State timer:number = -1

  aboutToAppear(): void {
    this.splash()
  }

  aboutToDisappear(): void {
    clearInterval(this.timer)
  }

  // 骨架屏闪屏
  splash() {
    this.timer = setInterval(()=>{
      if(this.currentColor === '#f3f4f5'){
        this.currentColor = '#f7f8f9'
      }else{
        this.currentColor = '#f3f4f5'
      }
    },100)
  }

  @Builder
  getSingleItem() {
    Row({ space: 10 }) {
      if(this.showAvatar){
        Row()
          .width(40)
          .height(40)
          .backgroundColor(this.currentColor)
          .borderRadius(20)
      }
      Column({ space: 10 }) {
        ForEach(['30%', '90%', '100%', '50%'], (item: string) => {
          Row()
            .width(item)
            .height(26)
            .backgroundColor(this.currentColor)
        }, (item: string) => item)
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
    }
    .alignItems(VerticalAlign.Top)
  }

  build() {
    Column({ space: 30 }) {
      if(this.count > 0){
        ForEach(Array.from(Array(this.count)), () => {
          this.getSingleItem()
        })
      }
    }
    .width('100%')
    .height('100%')
    .padding(20)
    .alignItems(HorizontalAlign.Start)
    .backgroundColor($r('app.color.white'))
  }
}