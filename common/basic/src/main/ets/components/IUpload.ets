import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { ImageListModel } from '../models';
import { IPreview } from './IPreview';

@Component
export struct IUpload {
  @Prop title: string = ''
  @Prop maxSelectNumber: number = 3
  // 初始化变量保存图片
  @Prop imageList: ImageListModel[] = []
  @State selectIndex: number = 0
  onImageListChange: (imageList: ImageListModel[]) => void = () => {}
  // 弹窗控制器
  customDialogController: CustomDialogController = new CustomDialogController({
    builder: IPreview({
      urls: this.imageList.map((item: ImageListModel) => item.url),
      selectIndex: this.selectIndex
    }),
    // 自定义弹框样式
    customStyle: true
  })

  // 唤醒系统相册
  async selectImage() {
    // 创建图库选择器实例
    const photoViewPicker = new photoAccessHelper.PhotoViewPicker();
    // 打开系统相册
    const result = await photoViewPicker.select({
      maxSelectNumber: this.maxSelectNumber - this.imageList.length,
      MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE
    })

    const imageList: ImageListModel[] = result.photoUris.map((item: string) => {
      return { url: item } as ImageListModel
    })
    // 将选择的图片保存到imageList
    this.imageList.push(...imageList)

    // 传入图片时触发
    this.onImageListChange(this.imageList)

    // 将选择的图片存储到沙箱（提货时存入沙箱）
    // saveLocalFile(this.imageList)
  }

  build() {
    Column() {
      if (this.title) {
        Text(this.title)
          .fontSize(14)
          .fontWeight(400)
          .lineHeight(20)
          .fontColor($r('app.color.text_secondary'))
          .margin({
            top: 16,
            bottom: 16
          })
      }
      Grid() {
        ForEach(this.imageList, (item: ImageListModel, index: number) => {
          GridItem() {
            Stack({alignContent: Alignment.TopEnd}){
              Image(item.url)
                .width(95)
                .height(95)
                .borderRadius(10)
                .onClick(() => {
                  // 打开弹窗
                  this.customDialogController.open()
                  // 绑定index，实现点击弹出对应图片
                  this.selectIndex = index
                })
              // 删除图片按钮图标
              Image($r('app.media.ic_btn_delete'))
                .width(30)
                .height(30)
                .onClick(()=>{
                  // 删除对应下标的图片
                  this.imageList.splice(index, 1)
                  // 更新父组件图片列表
                  this.onImageListChange(this.imageList)
                })
            }
          }
        })

        // 超过最大上传图片数时隐藏
        if (this.imageList?.length < this.maxSelectNumber) {
          GridItem() {
            Row() {
              Image($r('app.media.ic_add_img'))
                .width(30)
                .height(30)
            }
            .width(95)
            .height(95)
            .backgroundColor('#f2f2f2')
            .justifyContent(FlexAlign.Center)
            .borderRadius(10)
            .onClick(() => {
              this.selectImage()
            })
          }
        }
      }
      .columnsTemplate('1fr 1fr 1fr')
      .columnsGap(10)
      .rowsGap(10)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }
}