import { request } from "@kit.BasicServicesKit"
import { BASE_URL } from "../constants"
import { ImageListModel, ResponseDataModel } from "../models"
import { UserSettingClass } from "../utils"


export const uploadFile = async (context: Context, fileParam: request.File[]) => {
  // 获取token
  const setting: UserSettingClass = new UserSettingClass(context)
  const token: string = setting.getUserToken()
  // 文件上传的配置
  const config: request.UploadConfig = {
    // 请求的接口地址
    url: BASE_URL + '/files/upload',
    // 请求方式
    method: 'POST',
    // header
    header: {
      Authorization: token || ''
    },
    data: [],
    files: fileParam,
  }
  // 发送文件上传的请求
  const task = await request.uploadFile(context, config)

  return new Promise<ImageListModel[]>((resolve, reject) => {
    try {
      // 保存上传的地址
      const imageList: ImageListModel[] = []
      // 监听文件上传成功
      task.on('headerReceive', (headers: object) => {
        if (headers['body']) {
          const result = JSON.parse(headers['body']) as ResponseDataModel
          if (result.code === 200) {
            imageList.push({
              url: result.data,
            })
          }
        }
      })
      // 监听文件上传失败
      task.on('fail', () => {
        reject(new Error('上传失败'))
      })
      // 监听文件上传，不管成功失败都会触发
      task.on('complete', () => {
        resolve(imageList)
      })
    } catch (error) {
      console.log('Error', error)
    }
  })
}