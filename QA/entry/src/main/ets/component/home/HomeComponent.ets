import { PathName } from "../../pages/Index";
import { followingComponent } from "./FollowingComponent";
import { suggestedComponent } from "./SuggestedComponent";


interface homeTabInfoParam {
  name: Resource;
}

interface homeTabUseParam {
  selected: boolean;
}

interface homeTabParam {
  info: homeTabInfoParam;
  use: homeTabUseParam;
}

@Builder
function homeTabItem(param: homeTabParam) {
  Column() {
    if (param.use.selected) {
      Text(param.info.name)
        .fontSize(20)
        .fontColor($r("app.color.primary_font"))
        .border({ width: { bottom: 5 }, color: $r("app.color.theme") })
    } else {
      Text(param.info.name)
        .fontSize(20)
        .fontColor($r("app.color.secondary_font"))
    }
  }
}

@ComponentV2
struct HomeComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local currentIndex: number = 1;
  @Local bindSheetEditShow: boolean = false;
  tabsController: TabsController = new TabsController();
  tabsBuilder: [WrappedBuilder<[]>, WrappedBuilder<[homeTabParam]>, homeTabInfoParam][] = [
    [wrapBuilder(followingComponent), wrapBuilder(homeTabItem), { name: $r("app.string.homeFollowing") }],
    [wrapBuilder(suggestedComponent), wrapBuilder(homeTabItem), { name: $r("app.string.homeSuggested") }]
  ]

  @Builder
  search() {
    Row() {
      Text($r("app.string.inputSearch"))
        .fontColor($r("app.color.secondary_font"))
      Row({ space: 12 }) {
        Divider()
          .color($r("app.color.theme"))
          .vertical(true)
          .strokeWidth(2)
          .height("50%")
        Text($r("app.string.search"))
          .fontColor($r("app.color.theme"))
      }
    }
    .padding({ left: 12, right: 12 })
    .justifyContent(FlexAlign.SpaceBetween)
    .width("100%")
    .height(36)
    .border({ width: 2, color: $r("app.color.theme"), radius: "50%" })
    .onClick(() => {
      this.pathStack.pushPath({ name: PathName.Search })
    })
  }

  @Builder
  tabs() {
    Tabs({ controller: this.tabsController }) {
      Repeat(this.tabsBuilder).each((item0) => {
        TabContent() {
          item0.item[0].builder()
        }
      })
    }
    .barHeight(0)
    .layoutWeight(1)
    .scrollable(false)
    .onAppear(() => {
      this.tabsController.changeIndex(this.currentIndex);
    })
  }

  @Builder
  tabBar() {
    Row() {
      Row({ space: 12 }) {
        Repeat(this.tabsBuilder).each((item0) => {
          Column() {
            item0.item[1].builder({ info: item0.item[2], use: { selected: item0.index == this.currentIndex } })
          }
          .onClick(() => {
            this.currentIndex = item0.index;
            this.tabsController.changeIndex(this.currentIndex);
          })
        })
      }

      Image($r("app.media.conditions"))
        .width(24)
        .aspectRatio(1)
        .bindSheet(this.bindSheetEditShow!!, this.setting())
        .onClick(() => {
          this.bindSheetEditShow = !this.bindSheetEditShow;
        })
    }
    .width("100%")
    .justifyContent(FlexAlign.SpaceBetween)
  }

  @Builder
  setting() {
    Text($r("app.string.customizeHome"))
  }

  build() {
    Column({ space: 12 }) {
      this.search()
      this.tabBar()
      this.tabs()
    }
    .height("100%")
    .width("100%")
    .padding({ left: 12, right: 12 })
  }
}

@Builder
export function homeComponent() {
  HomeComponent()
}
