import { networkUtils } from "../utils/network/NetworkUtils";
import { AnswerInfo } from "./data/AnswerInfo";
import { QuestionInfo } from "./data/QuestionInfo";
import { userInfo } from "./data/UserInfo";
import { imageFileUtils } from "../utils/file/ImageFileUtils";
import { AnswerImageInfo } from "./data/AnswerImageInfo";

@ComponentV2
struct WriteAnswerComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Param @Require questionInfo: QuestionInfo;
  @Local answerInfo: AnswerInfo = new AnswerInfo();

  aboutToAppear(): void {
    this.answerInfo.questionInfo = this.questionInfo;
    this.answerInfo.userInfo = userInfo;
  }

  @Builder
  titleBar() {
    RelativeContainer() {
      Image($r("app.media.left"))
        .width(32)
        .fillColor($r("app.color.svg_fill"))
        .alignRules({
          left: { anchor: "__container__", align: HorizontalAlign.Start },
          center: { anchor: "__container__", align: VerticalAlign.Center }
        })
        .onClick(() => {
          this.pathStack.pop();
        })
      Text($r("app.string.writeAnswer"))
        .fontSize(16)
        .fontColor($r("app.color.primary_font"))
        .alignRules({
          middle: { anchor: "__container__", align: HorizontalAlign.Center },
          center: { anchor: "__container__", align: VerticalAlign.Center }
        })
      Button($r("app.string.publish"))
        .backgroundColor($r("app.color.theme"))
        .alignRules({
          right: { anchor: "__container__", align: HorizontalAlign.End },
          center: { anchor: "__container__", align: VerticalAlign.Center }
        })
        .onClick(() => {
          if (this.answerInfo.content) {
            networkUtils.putAnswerInfo(this.answerInfo.getIAnswerInfo())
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
    if (this.answerInfo.image?.length != 0) {
      Scroll() {
        Row() {
          Repeat(this.answerInfo.image).each((item0) => {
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
                  this.answerInfo.image?.splice(item0.index, 1);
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
            const arrImageInfo: AnswerImageInfo[] = [];
            for (let i = 0; i < value0.length; ++i) {
              const answerImageInfo = new AnswerImageInfo();
              answerImageInfo.answerInfo = this.answerInfo;
              answerImageInfo.image = value0[i];
              arrImageInfo.push(answerImageInfo);
            }
            this.answerInfo.image = arrImageInfo;
          })
        })
    }
  }

  build() {
    NavDestination() {
      Column() {
        Scroll() {
          Column() {
            this.titleBar()
            Column() {
              Text(this.questionInfo.title)
            }
            .width("100%")
            .alignItems(HorizontalAlign.Start)

            TextArea({ placeholder: $r("app.string.inputAnswer"), text: this.answerInfo.content!! })
              .layoutWeight(1)
              .backgroundColor($r("app.color.primary_background"))
              .fontColor($r("app.color.primary_font"))
              .border({ width: { bottom: 1 }, radius: 0, color: $r("app.color.border") })
            this.imageList()

            this.toolBar()
          }
        }
        .height("100%")
        .width("100%")
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}

export interface WriteAnswerComponentParam {
  questionInfo: QuestionInfo;
}

@Builder
export function writeAnswerComponent(param: WriteAnswerComponentParam) {
  WriteAnswerComponent({ questionInfo: param.questionInfo })
}