@Component
export struct IList {
  @Prop finishedText: string = '没有更多数据'
  @Prop loadingText: string = '拼命加载中'
  @Prop dataSource: object[] = []
  // 初始化一个变量保存请求的状态, false未上拉加载，true下来加载中
  @Prop loading: boolean = false
  // 初始化一个变量保存数据是否全部请求到
  @Prop finished: boolean = false
  // 保存下拉刷新的状态
  @Prop refreshIng: boolean = false
  @Prop refreshStatus: number = RefreshStatus.Inactive
  onLoad: (flag?: boolean) => void = () => {}
  // 下拉刷新的方法
  onRefresh: () => Promise<void> = async () => {}

  @Builder
  getRefreshBuilder() {
    Row() {
      LoadingProgress()
        .width(40)
        .aspectRatio(1)
        .color($r('app.color.primary'))
      Text(this.getRefreshText())
        .fontSize(14)
        .fontColor($r('app.color.text_secondary'))
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  getBottom() {
    Row() {
      if (this.finished) {
        Text(this.finishedText)
          .fontSize(12)
          .fontColor($r('app.color.text_secondary'))
      } else {
        LoadingProgress()
          .width(20)
          .aspectRatio(1)
        Text(this.loadingText)
          .fontSize(12)
          .fontColor($r('app.color.text_secondary'))
      }
    }
    .width('100%')
    .padding(10)
    .justifyContent(FlexAlign.Center)
  }

  getRefreshText(): string {
    switch (this.refreshStatus) {
      case RefreshStatus.Inactive:
        return ''
    // 如果下拉的距离小于刷新的距离，提示文本为继续下拉
      case RefreshStatus.Drag:
        return '继续下拉'
    // 如果下拉距离超过刷新距离，松手刷新
      case RefreshStatus.OverDrag:
        return '松手刷新'
    // 如果当前的状态是刷新中：正在刷新
      case RefreshStatus.Refresh:
        return '正在刷新'
      default:
        return ''
    }
  }

  @BuilderParam renderItem: (item: object) => void

  build() {
    // 下拉刷新
    Refresh({ refreshing: $$this.refreshIng, builder: this.getRefreshBuilder }) {
      List({ space: 10 }) {
        ForEach(this.dataSource, (item: object) => {
          ListItem() {
            this.renderItem(item)
          }
        })
        ListItem() {
          this.getBottom()
        }
      }
      .width('100%')
      .height('100%')
      .padding(10)
      .backgroundColor($r('app.color.background_page'))
      // 滚动到底部触发，第一次也会触发(作为第一次进入页面时请求一波数据)
      .onReachEnd(() => {
        if (this.loading) {
          // 上拉加载中，不重复发请求
          return
        }
        if (this.finished) {
          return
        }
        this.onLoad()
      })
    }
    .onStateChange(async (state) => {
      // 下拉刷新的状态发生变化时触发
      this.refreshStatus = state
      // “下拉刷新” 时再执行，否则会出现页码错误，上拉时少数据
      if (this.refreshStatus === RefreshStatus.Refresh) {
        await this.onRefresh()
        this.refreshIng = false
      }
    })
  }
}