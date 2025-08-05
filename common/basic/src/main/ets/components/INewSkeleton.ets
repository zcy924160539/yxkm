@Component
export struct INewSkeleton {
  customWidth: number | string = ''
  customHeight: number | string = ''
  circle: boolean = false
  @Prop
  bgColor: string = '#f3f4f5'
  bdRadius: number | string | BorderRadiuses = ''
  @State timer:number = -1

  aboutToAppear(): void {
    this.splash()
  }

  aboutToDisappear(): void {
    clearInterval(this.timer)
  }

  // 骨架屏闪屏 bgColor加装饰器@Prop
  splash() {
    this.timer = setInterval(()=>{
      if(this.bgColor === '#f3f4f5'){
        this.bgColor = '#f7f8f9'
      }else{
        this.bgColor = '#f3f4f5'
      }
    },300)
  }

  build() {
    Row(){

    }
    .width(this.customWidth)
    .height(this.circle ? this.customWidth : this.customHeight)
    .borderRadius(this.circle ? this.customWidth : this.bdRadius)
    .backgroundColor(this.bgColor)
  }
}
