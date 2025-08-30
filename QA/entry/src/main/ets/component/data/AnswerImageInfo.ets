import { AnswerInfo } from "./AnswerInfo";

@ObservedV2
export class AnswerImageInfo {
  @Trace id?: number;
  @Trace answerInfo?: AnswerInfo;
  @Trace image?: string;

  getIQuestionImage() {
    return {
      answerImageId: this.id,
      answerId: this.answerInfo?.id,
      answerImage: this.image
    } as IAnswerImageInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    if (value["answer"]) {
      const answer = new AnswerInfo();
      answer.jsonToInfo(value["answer"]);
      this.answerInfo = answer;
    }
    this.image = value["answer_image"];
  }
}

export interface IAnswerImageInfo {
  answerImageId: number;
  answerId: number;
  answerImage: string;
}