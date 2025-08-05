import { fileIo } from "@kit.CoreFileKit"
import { util } from "@kit.ArkTS"
import { ImageListModel } from "../models"
import { request } from "@kit.BasicServicesKit"
import { uploadFile } from "../api"

export const saveLocalFile = async (dataSource: ImageListModel[]) => {
  // 1. 获取到存储沙箱的目录
  const saveDir = getContext().cacheDir

  // 创建一个数组保存要上传的文件列表
  const fileParams: request.File[] = []
  dataSource.forEach((item: ImageListModel) => {
    // 2. 设置图片的名称（用鸿蒙工具包util的方法随机生成UUID）
    const imgName = util.generateRandomUUID() + '.jpg'
    // 3. 读取要保存到沙箱的图片文件数据
    const file = fileIo.openSync(item.url, fileIo.OpenMode.READ_ONLY)
    // 4. 将选择的图片拷贝到沙箱目录中
    fileIo.copyFileSync(file.fd, `${saveDir}/${imgName}`)
    // 5. 关闭文件的读取
    fileIo.closeSync(file.fd)

    // 将上传的没一个文件上传到fileParams中
    fileParams.push({
      filename: imgName,
      name: 'file',
      type: 'jpg',
      uri: `internal://cache/${imgName}`
    })
  })
  return await uploadFile(getContext(), fileParams)
}