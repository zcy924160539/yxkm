import { CustomDialogModel } from "../models"

@CustomDialog
// @Component
export struct IConfirm {
  // 1.实例化弹窗对象
  controller: CustomDialogController
  message: string = ''
  buttonList: CustomDialogModel[] = [
    {
      text: ''
    }
  ]

  // 2.定义弹窗内容
  build() {
    Row() {
      Column() {
        Row() {
          Text(this.message)
            .fontSize(16)
            .fontWeight(600)
            .fontColor($r('app.color.text_primary'))
        }
        .width('100%')
        .height(88)
        .justifyContent(FlexAlign.Center)
        .border({
          width: {
            bottom: 1
          },
          color: $r('app.color.background_divider')
        })

        Row() {
          ForEach(this.buttonList, (item: CustomDialogModel, index: number) => {
            Text(item.text)
              .fontSize(item.fontSize || 16)
              .textAlign(TextAlign.Center)
              .layoutWeight(1)
              .fontColor(item.fontColor || $r('app.color.text_secondary'))
              .height('100%')
              .border({
                width: {
                  // 两个以上，按钮显示左边框
                  left: index > 0 ? 1 : 0
                },
                color: $r('app.color.background_divider')
              })
              .onClick(async ()=>{
                if(item.action){
                  await item.action()
                }else{
                  this.controller.close()
                }
              })
          }, (item: CustomDialogModel) => item.text)
        }
        .width('100%')
        .height(49)
      }
      .width('100%')
      .backgroundColor($r('app.color.white'))
      .borderRadius(12)
    }
    .width('100%')
    .padding({
      left: 25,
      right: 25
    })
  }
}