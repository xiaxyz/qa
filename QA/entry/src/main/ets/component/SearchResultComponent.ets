import { PathName } from "../pages/Index";
import { networkUtils } from "../utils/network/NetworkUtils";
import { AnswerComponentParam } from "./AnswerComponent";
import { QuestionInfo } from "./data/QuestionInfo";

@ComponentV2
struct SearchResultComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local questionList: QuestionInfo[] = [];
  @Param @Require title: string;

  aboutToAppear(): void {
    networkUtils.getQuestionInfoByTitleLike(this.title).then((value0) => {
      for (let i = 0; i < (value0 as object[]).length; ++i) {
        let i_questionInfo = new QuestionInfo();
        i_questionInfo.jsonToInfo(value0![i]);
        this.questionList.push(i_questionInfo);
      }
    });
  }

  @Builder
  searchTitle() {
    Row({ space: 12 }) {
      Image($r("app.media.left"))
        .width(32)
        .aspectRatio(1)
        .fillColor($r("app.color.svg_fill"))
        .onClick(() => {
          this.pathStack.pop();
        })
      Row() {
        Stack() {
          Image($r("app.media.search"))
            .width(24)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
        }
        .height("100%")
        .aspectRatio(1)
        .border({ radius: { topLeft: "50%", bottomLeft: "50%" } })
        .backgroundColor($r("app.color.input_background"))

        TextInput({text: this.title!!})
          .height("100%")
          .border({ radius: { topRight: "50%", bottomRight: "50%" } })
          .backgroundColor($r("app.color.input_background"))
          .layoutWeight(1)
          .onFocus(() => {
            this.pathStack.pop();
          })
      }
      .layoutWeight(1)
    }
    .width("100%")
    .height(36)
  }

  @Builder
  questionItem(index: number) {
    Column() {
      Column() {
        Text(this.questionList[index].title)
          .fontSize(20)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(this.questionList[index].userInfo?.name)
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

  build() {
    NavDestination() {
      Column() {
        this.searchTitle()
        Column() {
          Scroll() {
            Column({ space: 12 }) {
              Repeat(this.questionList).each((item0) => {
                this.questionItem(item0.index)
              })
            }
          }
          .scrollBar(BarState.Off)
          .edgeEffect(EdgeEffect.Spring)
        }
        .layoutWeight(1)
        .justifyContent(FlexAlign.Start)
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
    .hideToolBar(true)
  }
}

export interface SearchResultComponentParam {
  title: string;
}

@Builder
export function searchResultComponent(param: SearchResultComponentParam) {
  SearchResultComponent({ title: param.title })
}