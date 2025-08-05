// 1. 安装axios (ohpm install @ohos/axios)
// 2. 引入axios
import axios, { AxiosError, AxiosResponse, InternalAxiosRequestConfig } from '@ohos/axios'
import { UserSettingClass } from '.';
import { BASE_URL } from '../constants';
import { promptAction, router } from '@kit.ArkUI';

// 3. 创建axios实例
const service = axios.create({
  baseURL: BASE_URL,
  timeout: 10000
})

// 4. 创建请求拦截器
service.interceptors.request.use((config: InternalAxiosRequestConfig) => {
  // 从首选项获取token
  const setting: UserSettingClass = new UserSettingClass(getContext())
  const token = setting.getUserToken()
  if(token){
    // 将token传入请求头
    config.headers.Authorization = token
  }
  return config;
}, (error: AxiosError) => {
  // Do something with the request error.
  return Promise.reject(error);
});

// 5. 创建响应拦截器
service.interceptors.response.use((response: AxiosResponse) => {
  if(response.status === 200 && response.data.code === 200){
    return response.data.data;
  }
}, (error: AxiosError) => {
  // token过期处理
  if(error.response?.status === 401){
    promptAction.showToast({
      message: '登录超时'
    })
    const setting = new UserSettingClass(getContext())
    // 删除原来的token（或者把token设置为空）
    // setting.deleteUserToken()
    setting.setUserToken('')
    // 重新登录
    router.replaceUrl({
      url: 'pages/Login/Login'
    })
  }
  return Promise.reject(error);
});

// 6. 创建自定义的请求方式
class Http {
  static get<T>(url: string, params?: object) {
    return service.get<null, T>(url, { params })
  }

  static post<T>(url: string, data?: object) {
    return service.post<null, T>(url, data)
  }

  static put<T>(url: string, data?: object) {
    return service.put<null, T>(url, data)
  }

  static delete<T>(url: string, data?: object) {
    return service.delete<null, T>(url, data)
  }
}

// 7. 导出自定义的请求方式
export { Http }