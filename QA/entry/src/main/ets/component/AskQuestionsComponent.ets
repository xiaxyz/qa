import { imageFileUtils } from "../utils/file/ImageFileUtils";
import { networkUtils } from "../utils/network/NetworkUtils";
import { QuestionImageInfo } from "./data/QuestionImageInfo";
import { QuestionInfo } from "./data/QuestionInfo";
import { userInfo, UserInfo } from "./data/UserInfo";

@ComponentV2
struct AskQuestionsComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local questionInfo: QuestionInfo = new QuestionInfo();

  @Builder
  titleBar() {
   RelativeContainer() {
      Image($r("app.media.left"))
        .width(32)
        .fillColor($r("app.color.svg_fill"))
        .alignRules({
          left: {anchor: "__container__", align: HorizontalAlign.Start},
          center: {anchor: "__container__", align: VerticalAlign.Center}
        })
        .onClick(() => {
          this.pathStack.pop();
        })
      Text($r("app.string.askQuestionTitle"))
        .fontSize(16)
        .fontColor($r("app.color.primary_font"))
        .alignRules({
          middle: {anchor: "__container__", align: HorizontalAlign.Center},
          center: {anchor: "__container__", align: VerticalAlign.Center}
        })
      Button($r("app.string.publish"))
        .backgroundColor($r("app.color.theme"))
        .alignRules({
          right: {anchor: "__container__", align: HorizontalAlign.End},
          center: {anchor: "__container__", align: VerticalAlign.Center}
        })
        .onClick(() => {
          if (this.questionInfo.title) {
            this.questionInfo.userInfo = userInfo;
            networkUtils.putQuestionInfo(this.questionInfo.getIQuestionInfo())
              .then((value0) => {
                if (value0) {
                  this.pathStack.pop();
                }
              });
          }
        })
    }
    .width("100%")
    .height(80)
  }

  @Builder
  imageList() {
    if (this.questionInfo.image?.length != 0) {
      Scroll() {
        Row() {
          Repeat(this.questionInfo.image).each((item0) => {
            RelativeContainer() {
              Image(item0.item.image)
                .aspectRatio(1)
              Button("×")
                .width(30)
                .aspectRatio(1)
                .padding(0)
                .fontSize(20)
                .alignRules({
                  right: { anchor: "__container__", align: HorizontalAlign.End },
                  top: { anchor: "__container__", align: VerticalAlign.Top }
                })
                .onClick(() => {
                  this.questionInfo.image?.splice(item0.index, 1);
                })
            }
            .height("100%")
            .aspectRatio(1)
          })
        }
        .height(120)
      }
      .width("100%")
      .scrollable(ScrollDirection.Horizontal)
    }
  }

  @Builder
  toolBar() {
    Row() {
      Button($r("app.string.addImage"))
        .backgroundColor($r("app.color.theme"))
        .onClick(() => {
          imageFileUtils.select(10)?.then((value0) => {
            const arrImageInfo: QuestionImageInfo[] = [];
            for (let i = 0; i < value0.length; ++i) {
              const questionImageInfo = new QuestionImageInfo();
              questionImageInfo.questionInfo = this.questionInfo;
              questionImageInfo.image = value0[i];
              arrImageInfo.push(questionImageInfo);
            }
            this.questionInfo.image = arrImageInfo;
          })
        })
    }
  }

  build() {
    NavDestination() {
      Column() {
        this.titleBar()
        TextArea({ placeholder: $r("app.string.inputQuestion"), text: this.questionInfo.title!! })
          .maxLength(100)
          .showCounter(true)
          .backgroundColor($r("app.color.primary_background"))
          .fontColor($r("app.color.primary_font"))
          .border({ width: { bottom: 1 }, radius: 0, color: $r("app.color.border") })
        TextArea({ placeholder: $r("app.string.inputQuestionDetails"), text: this.questionInfo.details!! })
          .layoutWeight(1)
          .fontColor($r("app.color.primary_font"))
          .backgroundColor($r("app.color.primary_background"))
        this.imageList()
        this.toolBar()
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}


@Builder
export function askQuestionsComponent() {
  AskQuestionsComponent()
}