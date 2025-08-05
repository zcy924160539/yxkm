import { Http } from "basic"
import { ApiConstants } from ".";
import { TaskListDataModel, TaskListParamsModel } from "../models";

/**
 * 任务列表相关接口
 */
export const getTaskListApi = (params: TaskListParamsModel): Promise<TaskListDataModel> => {
  return Http.get<TaskListDataModel>(ApiConstants.TASKS_LIST, params);
}