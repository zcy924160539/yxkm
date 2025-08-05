import { ICard, ICardItem, ISkeleton } from "basic"
import { getUserInfoApi, getUserTaskReportApi } from "../../api"
import { UserInfoModel, UserTaskInfoModel, UserTaskInoParamsModel } from "../../models"
import router from "@ohos.router"
import { MineSkeleton } from "./Skeleton/Mine-Skeleton"

@Component
export struct Mine {
  @State loading: boolean = false
  @State userInfo: UserInfoModel = {
    avatar: '',
    number: '',
    name: '',
    phone: ''
  } as UserInfoModel
  @State queryTaskParams: UserTaskInoParamsModel = {
    month: (new Date().getMonth() + 1).toString(),
    year: (new Date().getFullYear()).toString(),
  }
  @State userTaskInfo: UserTaskInfoModel = {
    completedAmounts: 0,
    transportMileage: 0,
    taskAmounts: 0
  } as UserTaskInfoModel
  // 发布，接收祖先组件传来的currentName
  @Consume
  // 监听currentName,currentName的值变化时，执行initUserInfo方法
  @Watch('initUserInfo')
  currentName: string

  async initUserInfo() {
    this.loading = true
    await this.getUserInfo()
    await this.getUserTaskInfo()
    this.loading = false
  }

  // 获取用户信息
  async getUserInfo() {
    try {
      // 当切到我的页面时，重新获取用户信息
      if (this.currentName === 'mine') {
        this.userInfo = await getUserInfoApi()
      }
    } catch (error) {
      console.log('error', error)
    }
  }

  // 获取任务数据
  async getUserTaskInfo() {
    try {
      this.userTaskInfo = await getUserTaskReportApi(this.queryTaskParams)
    } catch (error) {
      console.log('error', error)
    }
  }

  build() {
    Column() {
      if (this.loading && !this.userInfo.name && !this.userTaskInfo.taskAmounts) {
        // 显示骨架屏
        // ISkeleton()
        MineSkeleton()
      } else {
        Column() {
          // 用户信息的模块
          Column() {
            // 汽车图标（下拉刷新时显示）
            // 司机头像
            Image(this.userInfo?.avatar)
              .width(67)
              .height(67)
              .borderRadius(33.5)
            // 司机姓名
            Text(this.userInfo?.name)
              .fontSize(18)
              .fontWeight(400)
              .lineHeight(25)
              .margin({ top: 9, bottom: 9 })
              .fontColor($r('app.color.white'))
            // 司机编号
            Text(`司机编号: ${this.userInfo?.number}`)
              .fontSize(14)
              .fontWeight(400)
              .lineHeight(20)
              .fontColor($r('app.color.white'))
            // 手机号
            Text(`手机号: ${this.userInfo?.phone}`)
              .fontSize(14)
              .fontWeight(400)
              .lineHeight(20)
              .margin({ top: 10 })
              .fontColor($r('app.color.white'))
          }
          .backgroundImage($r('app.media.bg_page_my'))
          .height(280)
          .width('100%')
          .backgroundImageSize(ImageSize.Cover)
          // 垂直居中
          .justifyContent(FlexAlign.Center)
          // 水平居中
          .alignItems(HorizontalAlign.Center)

          // 本月任务
          Column() {
            Text('- 本月任务 -')
              .fontColor($r('app.color.text_secondary'))
              .lineHeight(20)
            Row() {
              Column() {
                Text(this.userTaskInfo.taskAmounts?.toString())
                  .fontSize(18)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(25)
                  .margin({ bottom: 17 })
                Text('任务总量')
                  .fontSize(12)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(17)
              }

              Column() {
                Text(this.userTaskInfo.completedAmounts?.toString())
                  .fontSize(18)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(25)
                  .margin({ bottom: 17 })
                Text('完成任务量')
                  .fontSize(12)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(17)
              }

              Column() {
                Text(this.userTaskInfo.transportMileage?.toString())
                  .fontSize(18)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(25)
                  .margin({ bottom: 17 })
                Text('运输里程(km)')
                  .fontSize(12)
                  .fontColor($r('app.color.text_primary'))
                  .lineHeight(17)
              }
            }
            .layoutWeight(1)
            .justifyContent(FlexAlign.SpaceAround)
            .width('100%')
          }
          .backgroundColor($r('app.color.white'))
          .borderRadius(8)
          .margin({
            left: 15,
            right: 15,
            top: -35,
            bottom: 15
          })
          .justifyContent(FlexAlign.SpaceBetween)
          .padding({
            top: 14,
            bottom: 14
          })
          .height(134)

          // 选项列表
          ICard() {
            // ICardItem(
            //   {
            //     leftText: '车辆信息',
            //     onRightClick: () => {
            //       AlertDialog.show({
            //         message: '123'
            //       })
            //     }
            //   }
            // )
            ICardItem({ leftText: '车辆信息' })
            ICardItem({ leftText: '任务数据' })
            ICardItem({
              leftText: '系统设置', onRightClick: () => {
                router.pushUrl({
                  url: 'pages/Setting/Setting'
                })
              }
            })
          }
        }
        .width('100%')
        .height('100%')
        .backgroundColor($r('app.color.background_page'))
      }
    }
  }
}