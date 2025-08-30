import { IQuestionImageInfo, QuestionImageInfo } from "./QuestionImageInfo";
import { IUserInfo, UserInfo } from "./UserInfo";

@ObservedV2
export class QuestionInfo {
  @Trace id?: number;
  @Trace title?: string;
  @Trace details?: string;
  @Trace datetime?: Date;
  @Trace userInfo?: UserInfo;
  @Trace image?: QuestionImageInfo[] = [];

  getIQuestionInfo() {
    return {
      questionId: this.id,
      questionTitle: this.title,
      questionDetails: this.details,
      questionDatetime: this.datetime,
      userInfo: this.userInfo?.getIUserInfo(),
      questionImage: this.image?.map((item): IQuestionImageInfo => {
        return item.getIQuestionImage();
      })
    } as IQuestionInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    this.title = value["question_title"];
    this.details = value["question_details"];
    this.datetime = new Date(value["question_datetime"]);
    if (value["user"]) {
      const user = new UserInfo();
      user.jsonToInfo(value["user"]);
      this.userInfo = user;
    }
    if (value["question_images"]) {
      const arrQuestionImage: object[] = value["question_images"];
      for (let i = 0; i < arrQuestionImage.length; ++i) {
        const questionImage = new QuestionImageInfo();
        questionImage.jsonToInfo(arrQuestionImage[i]);
        this.image?.push(questionImage);
      }
    }
  }
}

export interface IQuestionInfo {
  questionId: number;
  questionTitle: string;
  questionDetails: string;
  questionDatetime: Date;
  userInfo: IUserInfo;
  questionImage: IQuestionImageInfo[];
}