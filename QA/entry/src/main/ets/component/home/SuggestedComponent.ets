import { networkUtils } from "../../utils/network/NetworkUtils";
import { QuestionInfo } from "../data/QuestionInfo";
import { PathName } from "../../pages/Index";
import { AnswerComponentParam } from "../AnswerComponent";

@ComponentV2
struct SuggestedComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local questionList: QuestionInfo[] = [];
  @Local pageSize: number = 20;
  @Local pageIndex: number = 0;

  aboutToAppear(): void {
    networkUtils.getQuestionInfoByPage(this.pageSize, this.pageIndex).then((value0) => {
      for (let i = 0; i < (value0 as object[]).length; ++i) {
        let i_questionInfo = new QuestionInfo();
        i_questionInfo.jsonToInfo(value0![i]);
        this.questionList.push(i_questionInfo);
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
        Text(this.questionList[index].userInfo?.nickname ? this.questionList[index].userInfo?.nickname :
          this.questionList[index].userInfo?.name)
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
      .onReachEnd(() => {
        ++this.pageIndex;
        networkUtils.getQuestionInfoByPage(this.pageSize, this.pageIndex).then((value0) => {
          for (let i = 0; i < (value0 as object[]).length; ++i) {
            let questionInfoI = new QuestionInfo();
            questionInfoI.jsonToInfo(value0![i]);
            this.questionList.push(questionInfoI);
          }
        });
      })
    }
    .height("100%")
    .justifyContent(FlexAlign.Start)
  }
}

@Builder
export function suggestedComponent() {
  SuggestedComponent()
}