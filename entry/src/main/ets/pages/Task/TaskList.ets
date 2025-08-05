import { IList } from "basic";
import { getTaskListApi } from "../../api";
import { TaskListDataItemModel, TaskListDataModel, TaskListParamsModel, TaskTypeEnum } from "../../models"
import { TaskItemCard } from "./TaskItemCard"

@Component
export struct TaskList {
  @State taskList: TaskListDataItemModel[] = []
  @Prop queryParams: TaskListParamsModel = {
    page: 1,
    pageSize: 5,
    status: TaskTypeEnum.Waiting
  }
  // 初始化一个变量保存请求的状态, false未上拉加载，true下来加载中
  @State loading: boolean = false
  // 初始化一个变量保存数据是否全部请求到
  @State finished: boolean = false
  // 保存下拉刷新的状态
  @State refreshIng: boolean = false
  @State refreshStatus: number = RefreshStatus.Inactive

  @Builder
  renderItem(item: object){
    TaskItemCard({
      taskItem: item as TaskListDataItemModel
    })
  }

  onLoad = async (flag?: boolean) => {
    try {
      this.loading = true
      const res: TaskListDataModel = await getTaskListApi(this.queryParams)
      // 当前数据的页码大于总页面，数据请求完了，finished变成，不再发请求
      if (this.queryParams.page >= res.pages) {
        this.finished = true
      }
      // 页码增加
      this.queryParams.page++
      // 下拉刷新重置数组，上拉追加数组数据
      flag? this.taskList = res.items : this.taskList.push(...res.items)
      this.loading = false
    } catch (error) {
      console.log('error', error);
    }
  }

  // 下拉刷新的方法
  onRefresh = async () => {
    // 重置页码
    this.queryParams.page = 1
    this.finished = false
    await this.onLoad(true)
  }

  build() {
    IList({
      finishedText: '没有更多啦~~~',
      loadingText: '拼命加载中...',
      dataSource: this.taskList,
      renderItem: this.renderItem,
      onLoad: this.onLoad,
      onRefresh: this.onRefresh,
      loading: this.loading,
      finished: this.finished,
      refreshIng: this.refreshIng,
      refreshStatus: this.refreshStatus
    })
  }
}