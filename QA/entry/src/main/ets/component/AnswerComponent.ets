import { PathName } from "../pages/Index";
import { dateUtils } from "../utils/date/DateUtils";
import { networkUtils } from "../utils/network/NetworkUtils";
import { promptUtils } from "../utils/prompt/PromptUtils";
import { AnswerInfo } from "./data/AnswerInfo";
import { QuestionInfo } from "./data/QuestionInfo";
import { userInfo } from "./data/UserInfo";
import { UserHomeComponentParam } from "./UserHomeComponent";
import { WriteAnswerComponentParam } from "./WriteAnswerComponent";

@ComponentV2
struct AnswerComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Param @Require questionInfo: QuestionInfo;
  @Local answerList: AnswerInfo[] = [];

  aboutToAppear(): void {
    networkUtils.getAnswerInfoByQuestionId(this.questionInfo.id!).then((value0) => {
      for (let i = 0; i < (value0 as object[]).length; ++i) {
        const i_answerInfo = new AnswerInfo();
        i_answerInfo.jsonToInfo(value0![i]);
        this.answerList.push(i_answerInfo);
      }
    })
  }

  @Builder
  questionItem() {
    Column({ space: 24 }) {
      Text(this.questionInfo.title)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .fontSize(24)
        .fontColor($r("app.color.primary_font"))

      Text(this.questionInfo.details)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .fontSize(20)
        .fontColor($r("app.color.primary_font"))

      Text(this.questionInfo.userInfo?.nickname ? this.questionInfo.userInfo?.nickname : this.questionInfo.userInfo?.name)
        .fontColor($r("app.color.user_font"))
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .fontSize(20)
        .onClick(() => {
          this.pathStack.pushPath({
            name: PathName.UserHome,
            param: { userInfo: this.questionInfo.userInfo } as UserHomeComponentParam
          })
        })

      Repeat(this.questionInfo.image).each((item0) => {
        Image(item0.item.image)
          .width("100%")
          .border({ width: 1 })
      })
    }
    .margin({ top: 24 })
    .width("100%")
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  answerItem(index: number) {
    Column() {
      Row() {
        Text(this.answerList[index].userInfo?.nickname ? this.answerList[index].userInfo?.nickname : this.answerList[index].userInfo?.name)
          .fontColor($r("app.color.user_font"))
          .onClick(() => {
            this.pathStack.pushPath({
              name: PathName.UserHome,
              param: { userInfo: this.answerList[index].userInfo } as UserHomeComponentParam
            })
          })
        Text(dateUtils.toString(this.answerList[index].datetime!))
      }
      .width("100%")
      .justifyContent(FlexAlign.SpaceBetween)

      Text(this.answerList[index].content)
      Repeat(this.answerList[index].image).each((item0) => {
        Image(item0.item.image)
          .width("100%")
          .border({ width: 1 })
      })
    }
    .width("100%")
    .alignItems(HorizontalAlign.Start)
    .border({ width: { bottom: 1 }, color: $r("app.color.border") })
  }

  @Builder
  titleBar() {
    Row() {
      Image($r("app.media.left"))
        .width(36)
        .aspectRatio(1)
        .fillColor($r("app.color.svg_fill"))
        .onClick(() => {
          this.pathStack.pop();
        })
    }
    .width("100%")
    .justifyContent(FlexAlign.SpaceBetween)
  }

  @Builder
  toolBar() {
    Row({ space: 6 }) {
      Button($r("app.string.writeAnswer"))
        .backgroundColor($r("app.color.theme"))
        .onClick(() => {
          if (userInfo.id) {
            this.pathStack.pushPath({
              name: PathName.WriteAnswer,
              param: { questionInfo: this.questionInfo } as WriteAnswerComponentParam
            });
          } else {
            promptUtils.showToast(this.getUIContext(), $r("app.string.pleaseLogin"));
          }
        })
      Button($r("app.string.inviteAnswer"))
        .backgroundColor($r("app.color.theme"))
      Button($r("app.string.goodQuestion"))
        .backgroundColor($r("app.color.theme"))
    }
    .border({ radius: "50%" })
  }

  build() {
    NavDestination() {
      Column() {
        this.titleBar()
        Column() {
          Scroll() {
            Column({ space: 24 }) {
              this.questionItem()
              Divider()
                .width("100%")
                .height(1)
                .color($r("app.color.border"))
              Row() {
                Text($r("app.string.answer"))
                  .fontSize(20)
                  .fontColor($r("app.color.primary_font"))
              }
              .width("100%")
              .justifyContent(FlexAlign.Start)
              Column() {
                Repeat(this.answerList).each((item0) => {
                  this.answerItem(item0.index)
                })
              }
              .width("100%")
              .alignItems(HorizontalAlign.Start)
            }
            .width("100%")
          }
          .width("100%")
        }
        .width("100%")
        .layoutWeight(1)
        .justifyContent(FlexAlign.Start)

        this.toolBar()
      }
      .width("100%")
      .height("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}

export interface AnswerComponentParam {
  question: QuestionInfo;
}

@Builder
export function answerComponent(param: AnswerComponentParam) {
  AnswerComponent({ questionInfo: param.question })
}