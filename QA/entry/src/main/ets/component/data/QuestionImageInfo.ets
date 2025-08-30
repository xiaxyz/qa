import { QuestionInfo } from "./QuestionInfo";

@ObservedV2
export class QuestionImageInfo {
  @Trace id?: number;
  @Trace questionInfo?: QuestionInfo;
  @Trace image?: string;

  getIQuestionImage() {
    return {
      questionImageId: this.id,
      questionId: this.questionInfo?.id,
      questionImage: this.image
    } as IQuestionImageInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    if (value["question"]) {
      const question = new QuestionInfo();
      question.jsonToInfo(value["question"]);
      this.questionInfo = question;
    }
    this.image = value["question_image"];
  }
}

export interface IQuestionImageInfo {
  questionImageId: number;
  questionId: number;
  questionImage: string;
}