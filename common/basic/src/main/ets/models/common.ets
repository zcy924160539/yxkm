export interface RouterParamsModel {
  id: string
}

export interface ImageListModel{
  url: string
}

export class BaseBuildClass {
  title: string = ''
  value: string = ''
  icon?: ResourceStr = ''
}

export interface ResponseDataModel{
  code: number,
  msg: string,
  data: string
}