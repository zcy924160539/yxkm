// 封装存储数据的方法（通过首选项储存）
import { preferences } from "@kit.ArkData";
import { TOKEN_KEY, XSD_SETTING, XSD_SETTING_AD } from "../constants";
import { AdvertClass } from "../models/advert";

// 广告的默认配置(后台返回的广告配置)
export const defaultAd: AdvertClass = {
  // 广告时长
  adTime: 10,
  // 显示广告
  showAd: true,
  // 广告链接
  addUrl: '',
  // 广告图片
  adImage: $r('app.media.start')
}

export class UserSettingClass {
  context: Context

  constructor(context: Context) {
    // 初始化上下文对象
    this.context = context
  }

  // 创建仓库
  getStore() {
    return preferences.getPreferencesSync(this.context, { name: XSD_SETTING })
  }

  // 存储数据
  setUserAd(ad: AdvertClass){
    // 获取到创建的仓库
    const store = this.getStore()
    // 存储数据
    store.putSync(XSD_SETTING_AD, JSON.stringify(ad))
    // 数据写入磁盘（持久化存储）
    store.flush()
  }

  // 获取数据
  getUserAd(): AdvertClass{
    // 获取到创建的仓库
    const store = this.getStore()
    return JSON.parse(store.getSync(XSD_SETTING_AD, JSON.stringify(defaultAd)) as string)
  }

  setUserToken(token: string){
    const store = this.getStore()
    store.putSync(TOKEN_KEY, token)
    store.flush()
  }

  getUserToken(){
    const store = this.getStore()
    return store.getSync(TOKEN_KEY, '') as string
  }

  deleteUserToken(){
    const store = this.getStore()
    store.deleteSync(TOKEN_KEY)
    store.flush()
  }
}