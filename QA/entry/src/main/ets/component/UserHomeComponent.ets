import { PathName } from "../pages/Index";
import { eventHubUtils } from "../utils/event/EventHubUtils";
import { networkUtils } from "../utils/network/NetworkUtils";
import { AnswerComponentParam } from "./AnswerComponent";
import { AnswerInfo } from "./data/AnswerInfo";
import { IFollowInfo } from "./data/FollowInfo";
import { QuestionInfo } from "./data/QuestionInfo";
import { StringData } from "./data/StringData";
import { userInfo, UserInfo } from "./data/UserInfo";

interface userHomeTabInfoParam {
  name: Resource;
}

interface userHomeTabUseParam {
  selected: boolean;
}

interface userHomeTabParam {
  info: userHomeTabInfoParam;
  use: userHomeTabUseParam;
}

@Builder
function userHomeTabItem(param: userHomeTabParam) {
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
struct UserHomeComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Param @Require userInfo: UserInfo;
  @Local currentIndex: number = 0;
  @Local questionList: QuestionInfo[] = [];
  @Local answerList: AnswerInfo[] = [];
  @Local follow: boolean = false;
  tabsController: TabsController = new TabsController();
  tabsBuilder: [WrappedBuilder<[userHomeTabParam]>, userHomeTabInfoParam][] = [
    [wrapBuilder(userHomeTabItem), { name: $r("app.string.question") }],
    [wrapBuilder(userHomeTabItem), { name: $r("app.string.answer") }]
  ]

  aboutToAppear(): void {
    networkUtils.getFollowInfoByFolloweeIdAndFollowerId(userInfo.id!, this.userInfo.id!).then((value0) => {
      if (value0) {
        this.follow = true;
      }
    });
    networkUtils.getQuestionInfoByUserId(this.userInfo.id!).then((value0) => {
      for (let i = 0; i < (value0 as object[]).length; ++i) {
        const questionInfo = new QuestionInfo();
        questionInfo.jsonToInfo(value0![i]);
        this.questionList.push(questionInfo);
      }
    });
    networkUtils.getAnswerInfoByUserId(this.userInfo.id!).then((value0) => {
      for (let i = 0; i < (value0 as object[]).length; ++i) {
        const answerInfo = new AnswerInfo();
        answerInfo.jsonToInfo(value0![i]);
        this.answerList.push(answerInfo);
      }
    });
  }

  @Builder
  questionItem(index: number) {
    Column() {
      Column() {
        Text(this.questionList[index].title)
          .fontSize(20)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(this.questionList[index].userInfo?.nickname ? this.questionList[index].userInfo?.nickname : this.questionList[index].userInfo?.name)
          .fontSize(16)
          .fontColor($r("app.color.user_font"))
        Row() {
          Repeat(this.questionList[index].image).each((item0) => {
            Image(item0.item.image)
              .width(120)
              .aspectRatio(1)
          })
        }
      }
      .width("100%")
      .alignItems(HorizontalAlign.Start)

      Divider()
        .margin({ top: 12 })
        .width("100%")
        .height(1)
        .color($r("app.color.border"))
    }
    .width("100%")
    .onClick(() => {
      this.pathStack.pushPath({
        name: PathName.Answer,
        param: { question: this.questionList[index] } as AnswerComponentParam
      })
    })
  }

  @Builder
  questionTab() {
    Column() {
      Scroll() {
        Column() {
          Repeat(this.questionList).each((item0) => {
            this.questionItem(item0.index)
          })
        }
      }
    }
    .height("100%")
    .justifyContent(FlexAlign.Start)
  }

  @Builder
  answerItem(index: number) {
    Column() {
      Column() {
        Text(this.answerList[index].questionInfo?.title)
          .fontSize(20)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(this.answerList[index].content)
          .fontSize(18)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(this.answerList[index].userInfo?.nickname ? this.answerList[index].userInfo?.nickname : this.answerList[index].userInfo?.name)
          .fontSize(16)
          .fontColor($r("app.color.user_font"))
        Row() {
          Repeat(this.answerList[index].image).each((item0) => {
            Image(item0.item.image)
              .width(120)
              .aspectRatio(1)
          })
        }
      }
      .width("100%")
      .alignItems(HorizontalAlign.Start)

      Divider()
        .margin({ top: 12 })
        .width("100%")
        .height(1)
        .color($r("app.color.border"))
    }
    .width("100%")
    .onClick(() => {
      this.pathStack.pushPath({
        name: PathName.Answer,
        param: { question: this.answerList[index].questionInfo } as AnswerComponentParam
      })
    })
  }

  @Builder
  answerTab() {
    Scroll() {
      Column() {
        Repeat(this.answerList).each((item0) => {
          this.answerItem(item0.index)
        })
      }
      .height("100%")
      .justifyContent(FlexAlign.Start)
    }
  }

  @Builder
  titleBar() {
    Row() {
      Image($r("app.media.left"))
        .width(32)
        .aspectRatio(1)
        .fillColor($r("app.color.svg_fill"))
        .onClick(() => {
          this.pathStack.pop();
        })
    }
    .width("100%")
    .height(36)
  }

  @Builder
  operation() {
    if (this.userInfo.id != userInfo.id) {
      Row({ space: 12 }) {
        if (this.follow) {
          Button($r("app.string.unfollow"))
            .backgroundColor($r("app.color.theme"))
            .layoutWeight(1)
            .onClick(() => {
              networkUtils.removeFollowInfo({
                followeeInfo: userInfo.getIUserInfo(),
                followerInfo: this.userInfo.getIUserInfo()
              } as IFollowInfo).then((value0) => {
                this.follow = false;
                eventHubUtils.emit(this.getUIContext().getHostContext()!, StringData.userFollow);
              });
            })
        } else {
          Button($r("app.string.follow"))
            .backgroundColor($r("app.color.theme"))
            .layoutWeight(1)
            .onClick(() => {
              networkUtils.putFollowInfo({
                followeeInfo: userInfo.getIUserInfo(),
                followerInfo: this.userInfo.getIUserInfo()
              } as IFollowInfo).then((value0) => {
                this.follow = true;
                eventHubUtils.emit(this.getUIContext().getHostContext()!, StringData.userFollow);
              });
            })
        }
        Button($r("app.string.privateMessage"))
          .backgroundColor($r("app.color.secondary_background"))
      }
      .width("100%")
    } else {
      Row() {
        Button($r("app.string.edit"))
          .layoutWeight(1)
      }
    }
  }

  @Builder
  userTitle() {
    Column({ space: 12 }) {
      Row() {
        Image(this.userInfo.image)
          .width(60)
          .aspectRatio(1)
        Text(this.userInfo.nickname ? this.userInfo.nickname : this.userInfo.name)
          .fontSize(24)
          .fontColor($r("app.color.user_font"))
      }

      this.operation()
    }
    .margin({ top: 20 })
    .width("100%")
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  contentBar() {
    Row({ space: 12 }) {
      Repeat(this.tabsBuilder).each((item0) => {
        Column() {
          item0.item[0].builder({ info: item0.item[1], use: { selected: item0.index == this.currentIndex } })
        }
        .onClick(() => {
          this.currentIndex = item0.index;
          this.tabsController.changeIndex(this.currentIndex);
        })
      })
    }
    .width("100%")
  }

  build() {
    NavDestination() {
      Column({ space: 12 }) {
        this.titleBar()
        this.userTitle()
        this.contentBar()
        Tabs({ controller: this.tabsController }) {
          TabContent() {
            this.questionTab()
          }

          TabContent() {
            this.answerTab()
          }
        }
        .barHeight(0)
        .layoutWeight(1)
        .scrollable(false)
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}

export interface UserHomeComponentParam {
  userInfo: UserInfo;
}

@Builder
export function userHomeComponent(param: UserHomeComponentParam) {
  UserHomeComponent({ userInfo: param.userInfo })
}