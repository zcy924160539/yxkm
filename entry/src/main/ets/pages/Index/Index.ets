import { TabClass } from '../../models';
import { Mess } from '../Mess/Mess'
import { Mine } from '../Mine/Mine'
import { Task } from '../Task/Task'

@Entry
@Component
struct Index {
  // tabBar的数据
  @State tabsData: TabClass[] = [
    {
      title: '任务',
      icon: $r('app.media.ic_tab_btn_task'),
      name: 'task',
    },
    {
      title: '消息',
      icon: $r('app.media.ic_tab_btn_mess_nor'),
      name: 'mess',
    },
    {
      title: '我的',
      icon: $r('app.media.ic_tab_btn_mine_nor'),
      name: 'mine',
    },
  ]

  // 当前点击tab的index
  @State
  // 监听currentIndex,currentIndex的值变化时，执行updateName方法
  @Watch('updateName')
  currentIndex: number = 0

  // 订阅,跨组件传currentName
  @Provide currentName: string = 'task'

  updateName(){
    // tabBar下标变化的时候，改变currentName的值为当前tabBar的name
    this.currentName = this.tabsData[this.currentIndex].name
  }

  // 自定义tabBar的布局
  @Builder
  getTabBar(item: TabClass) {
    Column() {
      Image(item.icon)
        .width(22)
        .height(22)
        .fillColor(item.name === this.tabsData[this.currentIndex].name ? $r('app.color.primary'): $r('app.color.text_secondary'))
      Text(item.title)
        .fontSize(12)
        .fontWeight(400)
        .margin({ top: 5 })
        .fontColor(item.name === this.tabsData[this.currentIndex].name ? $r('app.color.primary'): $r('app.color.text_secondary'))
    }
  }

  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: $$this.currentIndex }) {
        ForEach(this.tabsData, (item: TabClass) => {
          TabContent() {
            if(item.name === "mess"){
              Mess()
            }else if(item.name === "mine"){
              Mine()
            }else if(item.name === "task"){
              Task()
            }
          }
          .tabBar(this.getTabBar(item))
        }, (item: TabClass) => item.name)
      }
      // tabs切换的时间
      .animationDuration(500)
    }
    .width('100%')
    .height('100%')
  }
}