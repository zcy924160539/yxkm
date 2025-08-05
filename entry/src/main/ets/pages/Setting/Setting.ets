import { ICard, ICardItem, IConfirm, INavBar, UserSettingClass } from 'basic';
import { router } from '@kit.ArkUI';

@Entry
@Component
struct Setting {
  // 1.实例化弹窗对象
  controller: CustomDialogController = new CustomDialogController({
    builder: IConfirm({
      message: '确定退出登录吗？',
      buttonList: [
        {
          text: '取消',
        },
        {
          text: '确定',
          fontColor: $r('app.color.primary'),
          action: ()=>{
            this.logout()
          }
        }
      ]
    }),
    customStyle: true,
  })

  // 退出登录
  logout(){
    // 清空token
    const setting = new UserSettingClass(getContext())
    setting.deleteUserToken()
    // 调用后端的退出登录接口（如果有的话）
    // 跳转到登录页
    router.replaceUrl({
      url: 'pages/Login/Login'
    })
    // 关闭弹窗
    this.controller.close()
  }

  build() {
    Column() {
      // 标题栏
      INavBar({ title: '系统设置' })
        .margin({
          bottom: 20
        })
      // 选项列表
      ICard() {
        ICardItem({ leftText: '换绑手机' })
        ICardItem({ leftText: '修改密码' })
        ICardItem({ leftText: '消息通知设置' })
        ICardItem({ leftText: '清除缓存' })
      }

      // 退出登录按钮
      Row() {
        Button('退出', { type: ButtonType.Normal })
          .width('100%')
          .height(60)
          .borderRadius(8)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.white'))// 3.调用弹窗
          .onClick(() => {
            this.controller.open()
          })
      }
      .width('100%')
      .padding({
        left: 15,
        right: 15
      })
      .margin({
        top: 20
      })
    }
    .height('100%')
    .width('100%')
    .backgroundColor($r('app.color.background_page'))
  }
}