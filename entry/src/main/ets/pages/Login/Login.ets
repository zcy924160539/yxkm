import { loginApi } from '../../api';
import { AccountForm } from '../../models'
import { router } from '@kit.ArkUI';
import { UserSettingClass } from 'basic';

// 1.给按钮绑定点击事件
// 2.定义保存账号密码的变量
// 3.将账号密码的变量与输入框进行双向绑定
// 4.进行表单的校验

@Entry
@Component
struct Login {
  // 初始化账号密码
  @State accountForm: AccountForm = {
    account: "",
    password: ""
  };
  // 控制登录的loading
  @State showLoading: boolean = false

  async  submitLogin() {
    // 显示loading
    this.showLoading = true
    // 调用登录接口
    try{
      const res = await loginApi(this.accountForm)
      // 将token存储到本地
      const setting: UserSettingClass = new UserSettingClass(getContext())
      setting.setUserToken(res)
      // 跳转到主页（首页）
      router.pushUrl({
        url: "pages/Index/Index"
      })
    }catch (e){
      console.log('error', e);
    } finally {
      // 关闭loading
      this.showLoading = false
    }




  }

  // 账号与密码非空处理
  getFormValidate(): boolean {
    if (this.accountForm.account && this.accountForm.password) {
      return true
    }
    return false
  }

  @Styles
  loginStyle(){
    .backgroundColor('#FFF')
    .height(58)
    .border({
      width: {
        bottom: 1
      },
      color: $r('app.color.background_divider')
    })
    .borderRadius(0)
  }

  build() {
    Column() {
      Text('小时达')
        .fontSize(18)
        .height(28)
        .fontColor($r('app.color.text_primary'))
        .fontWeight(600)
      Row() {
        Text('账号登录')
          .fontSize(24)
          .fontWeight(700)
        Row() {
          Text('手机号登录')
            .fontSize(16)
            .fontColor($r('app.color.primary'))
            .fontWeight(600)
          Image($r('app.media.ic_angle'))
            .width(10)
            .height(10)
            .margin({ left: 5 })
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ top: 50, bottom: 50 })

      TextInput({ placeholder: '请输入账号', text: $$this.accountForm.account })
        .loginStyle()
      TextInput({ placeholder: '请输入密码', text: $$this.accountForm.password })
        .type(InputType.Password)
        // .showPasswordIcon(true)
        .loginStyle()
      Button({ type: ButtonType.Capsule }) {
        Row() {
          if (this.showLoading) {
            LoadingProgress()
              .width(20)
              .height(20)
              .color($r('app.color.white'))
              .margin({ right: 12 })
          }
          Text('登录')
            .fontColor($r('app.color.white'))
        }
      }
      .width('100%')
      .height(50)
      .margin({ top: 50 })
      .backgroundColor(this.getFormValidate() ? $r('app.color.primary') : $r('app.color.primary_disabled'))
      .enabled(this.getFormValidate() ? true : false)
      .onClick(() => {
        this.submitLogin()
      })
    }
    .width('100%')
    .padding({ left: 32, right: 32 })
    .margin({ top: 40 })
  }
}