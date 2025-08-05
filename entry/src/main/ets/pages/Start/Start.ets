import { AdvertClass, UserSettingClass } from 'basic'
import { window } from '@kit.ArkUI'

@Entry
@Component
struct Start {
  @State adObj: AdvertClass = {} as AdvertClass
  @State timer: number = -1

  // 页面开始加载的生命周期
  aboutToAppear(): void {
    // 获取到本地存储的广告配置
    const setting: UserSettingClass = new UserSettingClass(getContext())
    this.adObj = setting.getUserAd()
    this.countDown()
  }

  // 当前页面销毁时，清除定时器
  aboutToDisappear(): void {
    clearInterval(this.timer)
  }

  // 销毁子窗口的方法
  closeWindow(){
    clearInterval(this.timer)
    // 1.查找到要销毁的window
    // 2.销毁window
    window.findWindow('ad_window').destroyWindow()
  }

  // 倒计时方法
  countDown() {
    this.timer = setInterval(() => {
      if (this.adObj.adTime === 0) {
        // 销毁子窗口
        this.closeWindow()
        return
      }
      this.adObj.adTime--
    }, 1000)
  }

  build() {
    Stack({ alignContent: Alignment.TopEnd }) {
      Image(this.adObj.adImage)
        .objectFit(ImageFit.Cover)
      Text(this.adObj.adTime + '秒后跳过')
        .padding({ left: 10, right: 10 })
        .margin({ top: 40, right: 20 })
        .height(30)
        .fontSize(14)
        .borderRadius(15)
        .textAlign(TextAlign.Center)
        .backgroundColor($r('app.color.background_page'))
        .onClick(()=>{
          this.closeWindow()
        })
    }
    .height('100%')
    .width('100%')
  }
}