import { promptAction, router } from '@kit.ArkUI'
import { BaseBuildClass, ImageListModel, INavBar, IToggleCard, IUpload, RouterParamsModel } from 'basic'
import { saveLocalFile } from 'basic/src/main/ets/utils/SaveLocalFile'
import { deliverApi, getTaskDetailInfoApi, pickUpApi } from '../../api'
import { DeliverModel, PickUpModel, TaskDetailInfoModel, TaskTypeEnum } from '../../models'
import { TaskDetailSkeleton } from './Skeleton/TaskDetail-Skeleton'

@Entry
@Component
struct TaskDetail {
  @State params: RouterParamsModel = {} as RouterParamsModel
  @State taskDetailInfo: TaskDetailInfoModel = {} as TaskDetailInfoModel
  @State skeletonStatus: boolean = false

  aboutToAppear(): void {
    this.getParamsData()
    this.getTaskDetailInfo()
  }

  // 获取任务列表页面传入的司机作业id
  getParamsData() {
    this.params = router.getParams() as RouterParamsModel
  }

  async getTaskDetailInfo() {
    try {
      this.skeletonStatus = true
      this.taskDetailInfo = await getTaskDetailInfoApi(this.params.id)
      this.skeletonStatus = false
    } catch (error) {
      console.log('error', JSON.stringify(error))
    }
  }

  @Builder
  getBaseContent() {
    Row() {
      Column() {
        // 寄取地址
        Row() {
          Text('起')
            .baseTextIconStyle().backgroundColor($r('app.color.text_primary'))
          Text(this.taskDetailInfo?.startAddress)
            .baseTextStyle()
        }
        .margin({ right: 21 })

        Row() {
          Text('止')
            .baseTextIconStyle().backgroundColor($r('app.color.primary'))
          Text(this.taskDetailInfo?.endAddress)
            .baseTextStyle()
        }
        .margin({ top: 14.5 })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
      .margin({ right: 10, top: 10 })

      Column() {
        Image($r('app.media.ic_navigation')).width(20).height(20)
        Text('开始导航').fontSize(14).margin({ top: 10 })
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ top: 20 })
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .alignItems(VerticalAlign.Center)
    .width('100%')

    Divider()
      .strokeWidth(2)
      .color($r('app.color.background_divider'))
      .margin({
        top: 21,
        left: 20,
        right: 8
      })
    this.getBaseContentItem({
      title: '任务编号',
      value: this.taskDetailInfo.transportTaskId,
    })
    this.getBaseContentItem({
      title: '联系人',
      value: this.taskDetailInfo.startHandoverName,
    })
    this.getBaseContentItem({
      title: '联系电话',
      value: this.taskDetailInfo.startHandoverPhone,
      icon: $r('app.media.ic_phone')
    })
    this.getBaseContentItem({
      title: '提货时间',
      value: this.taskDetailInfo.planDepartureTime,
    })
    this.getBaseContentItem({
      title: '预计送达时间',
      value: this.taskDetailInfo.planArrivalTime,
    })
  }

  @Builder
  getBaseContentItem(item: BaseBuildClass) {
    Row() {
      Text(item.title)
        .fontSize(14)
        .fontColor($r('app.color.text_secondary'))
        .lineHeight(20)
      Row() {
        Text(item.value).fontSize(14)
          .fontColor($r('app.color.text_primary'))
          .lineHeight(20)
        if (item.icon) {
          Image(item.icon).width(24).height(24)
        }
      }
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .width('100%')
    .margin({ top: 14 })
  }

  @Builder
  getDriverContent() {
    this.getBaseContentItem({
      title: '车牌号',
      value: this.taskDetailInfo.licensePlate,
    })
    this.getBaseContentItem({
      title: '司机姓名',
      value: this.taskDetailInfo.driverName,
    })
  }

  @Builder
  getTransLineContent() {
    Row() {
      Column() {
        Text(this.taskDetailInfo.startProvince).getProvinceStyle()
        Text(this.taskDetailInfo.startCity).fontSize(14).lineHeight(22)
      }.width(50)

      Image($r('app.media.ic_right_arrow')).width(36).height(22)
      Column() {
        Text(this.taskDetailInfo.endProvince).getProvinceStyle()
        Text(this.taskDetailInfo.endCity).fontSize(14).lineHeight(22)
      }.width(50)
    }.justifyContent(FlexAlign.SpaceBetween).alignItems(VerticalAlign.Center).width('100%').padding({
      left: 60,
      right: 40,
      top: 20,
      bottom: 20
    })
  }

  getPickUpEnable() {
    // 有图片返回true, 没有图片返回false
    return this.taskDetailInfo.cargoPictureList?.length && this.taskDetailInfo.cargoPickUpPictureList?.length ? true :
      false
  }

  @State queryPickUpParams: PickUpModel = {} as PickUpModel

  async submitPickUp() {
    try {
      this.queryPickUpParams.id = this.params.id
      this.queryPickUpParams.cargoPickUpPictureList = await saveLocalFile(this.taskDetailInfo.cargoPickUpPictureList)
      this.queryPickUpParams.cargoPictureList = await saveLocalFile(this.taskDetailInfo.cargoPictureList)
      await pickUpApi(this.queryPickUpParams)

      // 重新获取任务详情数据
      this.getTaskDetailInfo()
      promptAction.showToast({
        message: '提货成功'
      })
    } catch (error) {
      console.log('error', error)
    }
  }
  @State queryDeliverParams: DeliverModel = {} as DeliverModel
  async submitDeliver() {

    try {
      this.queryDeliverParams.id = this.params.id
      // 将选择的图片存储到沙箱（提货时存入沙箱）
      this.queryDeliverParams.deliverPictureList = this.taskDetailInfo.cargoPictureList
      this.queryDeliverParams.certificatePictureList = this.taskDetailInfo.cargoPickUpPictureList

      await deliverApi(this.queryDeliverParams)

      // 重新获取任务详情数据
      this.getTaskDetailInfo()
      promptAction.showToast({
        message: '交付成功'
      })
    } catch (error) {
      console.log('error', error)
    }
  }

  @Builder
  getBottomBtn() {
    if (this.taskDetailInfo.status === TaskTypeEnum.Waiting) {
      Row() {
        Button('延迟收货', { type: ButtonType.Capsule })
          .width(125)
          .height(50)
          .fontSize(16)
          .backgroundColor($r('app.color.btn_gray'))
          .fontColor($r('app.color.text_primary'))
          .margin({
            right: 13
          })
        Button('提货', { type: ButtonType.Capsule })
          .layoutWeight(1)
          .height(50)
          .fontSize(16)
          .backgroundColor(this.getPickUpEnable() ? $r('app.color.primary') : $r('app.color.primary_disabled'))
          .fontColor($r('app.color.white'))
          .enabled(this.getPickUpEnable())
          .onClick(() => {
            this.submitPickUp()
          })
      }
      .width('100%')
      .height(70)
      .padding({
        left: 15,
        right: 15
      })
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor($r('app.color.white'))
    } else if (this.taskDetailInfo.status === TaskTypeEnum.Line) {
      Row() {
        Button('上报异常', { type: ButtonType.Capsule })
          .width(125)
          .height(50)
          .fontSize(16)
          .backgroundColor($r('app.color.btn_gray'))
          .fontColor($r('app.color.text_primary'))
          .margin({
            right: 13
          })
        Button('交付', { type: ButtonType.Capsule })
          .layoutWeight(1)
          .height(50)
          .fontSize(16)
          .backgroundColor(this.getPickUpEnable() ? $r('app.color.primary') : $r('app.color.primary_disabled'))
          .fontColor($r('app.color.white'))
          .enabled(this.getPickUpEnable())
          .onClick(() => {
            this.submitDeliver()
          })
      }
      .width('100%')
      .height(70)
      .padding({
        left: 15,
        right: 15
      })
      .justifyContent(FlexAlign.SpaceBetween)
      .backgroundColor($r('app.color.white'))
    }

  }

  build() {
    if (this.skeletonStatus) {
      TaskDetailSkeleton()
    } else {
      Column() {
        // 顶部导航
        INavBar({ title: '任务详情', rightText: '取消任务' })

        // 详情
        Scroll() {
          Column() {
            IToggleCard({ title: '基本信息', toggleCard: true }) {
              this.getBaseContent()
            }

            IToggleCard({ title: '车辆司机信息' }) {
              this.getDriverContent()
            }

            IToggleCard({ title: '运输线路' }) {
              this.getTransLineContent()
            }

            IToggleCard({ title: '物品信息' })
            IToggleCard({ title: '提货信息' }) {
              IUpload({
                title: '请拍照上传回单凭证',
                imageList: this.taskDetailInfo.cargoPickUpPictureList || [],
                onImageListChange: (imageList: ImageListModel[]) => {
                  this.taskDetailInfo.cargoPickUpPictureList = imageList
                }
              })
              IUpload({
                title: '请拍照上传货品照片',
                imageList: this.taskDetailInfo.cargoPictureList || [],
                onImageListChange: (imageList: ImageListModel[]) => {
                  this.taskDetailInfo.cargoPictureList = imageList
                }
              })
            }
          }
        }
        .layoutWeight(1)
        .backgroundColor($r('app.color.background_page'))
        .padding({
          bottom: 20
        })

        // 底部按钮
        this.getBottomBtn()
      }
      .height('100%')
      .width('100%')
      .backgroundColor($r('app.color.background_page'))
    }
  }
}

@Extend(Text)
function baseTextIconStyle() {
  .width(22)
  .height(22)
  .fontColor($r('app.color.white'))
  .borderRadius(11)
  .textAlign(TextAlign.Center)
  .fontSize(12)
}

@Extend(Text)
function baseTextStyle() {
  .fontSize(14)
  .margin({
    left: 11,
    right: 11
  })
  .fontColor($r('app.color.text_secondary'))
  .lineHeight(20)
}

@Extend(Text)
function getProvinceStyle() {
  .fontSize(16).fontColor($r('app.color.text_primary')).lineHeight(22)
}