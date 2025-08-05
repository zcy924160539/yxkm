import { Http } from "basic";
import { ApiConstants } from ".";
import { DeliverModel, PickUpModel, TaskDetailInfoModel } from "../models";

/**
 * 任务详情相关接口
 */
export const getTaskDetailInfoApi = (jobId: string): Promise<TaskDetailInfoModel> => {
  return Http.get<TaskDetailInfoModel>(`${ApiConstants.TASKS_DETAILS}${jobId}`);
}

/**
 * 提货接口
 */
export const pickUpApi = (data: PickUpModel): Promise<null> => {
  return Http.post<null>(ApiConstants.TASKS_TAKE_DELIVERY, data)
}

/**
 * 交付接口
 */
export const deliverApi = (data: DeliverModel): Promise<null> =>{
  return Http.post<null>(ApiConstants.TASKS_DELIVER, data)
}