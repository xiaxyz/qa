import { AnswerImageInfo, IAnswerImageInfo } from "./AnswerImageInfo";
import { IQuestionInfo, QuestionInfo } from "./QuestionInfo";
import { IUserInfo, UserInfo } from "./UserInfo";

@ObservedV2
export class AnswerInfo {
  @Trace id?: number;
  @Trace content?: string;
  @Trace datetime?: Date;
  @Trace questionInfo?: QuestionInfo;
  @Trace userInfo?: UserInfo;
  @Trace image?: AnswerImageInfo[] = [];

  getIAnswerInfo() {
    return {
      answerId: this.id,
      answerContent: this.content,
      answerDatetime: this.datetime,
      questionInfo: this.questionInfo?.getIQuestionInfo(),
      userInfo: this.userInfo?.getIUserInfo(),
      answerImage: this.image?.map((item): IAnswerImageInfo => {
        return item.getIQuestionImage();
      })
    } as IAnswerInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    this.content = value["answer_content"];
    this.datetime = new Date(value["answer_datetime"]);
    if (value["question"]) {
      const question = new QuestionInfo();
      question.jsonToInfo(value["question"]);
      this.questionInfo = question;
    }
    if (value["user"]) {
      const user = new UserInfo();
      user.jsonToInfo(value["user"]);
      this.userInfo = user;
    }
    if (value["answer_images"]) {
      const arrAnswerImage: object[] = value["answer_images"];
      for (let i = 0; i < arrAnswerImage.length; ++i) {
        const answerImage = new AnswerImageInfo();
        answerImage.jsonToInfo(arrAnswerImage[i]);
        this.image?.push(answerImage);
      }
    }
  }
}

export interface IAnswerInfo {
  answerId: number;
  answerContent: string;
  answerDatetime: Date;
  questionInfo: IQuestionInfo;
  userInfo: IUserInfo;
  answerImage: IAnswerImageInfo[];
}