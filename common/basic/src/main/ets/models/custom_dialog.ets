export class CustomDialogModel {
  text: string = '取消'
  fontColor?: ResourceStr = $r('app.color.text_secondary')
  fontSize?: number = 16
  action?: () => void
}