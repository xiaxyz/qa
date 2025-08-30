import { rcp } from "@kit.RemoteCommunicationKit";
import { IAnswerImageInfo } from "../../component/data/AnswerImageInfo";
import { IAnswerInfo } from "../../component/data/AnswerInfo";
import { IFollowInfo } from "../../component/data/FollowInfo";
import { IPageInfo } from "../../component/data/PageInfo";
import { IQuestionImageInfo } from "../../component/data/QuestionImageInfo";
import { IQuestionInfo } from "../../component/data/QuestionInfo";
import { StringData } from "../../component/data/StringData";
import { IUserInfo } from "../../component/data/UserInfo";

class NetworkUtils {
  session: rcp.Session;

  constructor() {
    this.session = rcp.createSession();
  }

  get(url: string) {
    return this.session.get(url);
  }

  post(url: string, data: object) {
    return this.session.post(url, data);
  }

  putFollowInfo(followInfo: IFollowInfo) {
    return this.post(`${StringData.serviceUrl}/follow/add/follow`, followInfo).then((value0) => {
      console.log(`/follow/add/follow ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  removeFollowInfo(followInfo: IFollowInfo) {
    return this.post(`${StringData.serviceUrl}/follow/remove/follow`, followInfo).then((value0) => {
      console.log(`/follow/remove/follow ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  getFollowInfoByFolloweeIdAndFollowerId(followeeId: number, followerId: number) {
    return this.post(`${StringData.serviceUrl}/follow/get/followeeAndFollower`, {
      followeeInfo: { userId: followeeId } as IUserInfo,
      followerInfo: { userId: followerId } as IUserInfo
    } as IFollowInfo).then((value0) => {
      console.log(`/follow/get/followeeAndFollower ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  getUserInfoByFolloweeId(followeeId: number) {
    return this.post(`${StringData.serviceUrl}/follow/get/followee`,
      { followeeInfo: { userId: followeeId } as IUserInfo } as IFollowInfo).then((value0) => {
      console.log(`/follow/get/followee ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  getUserInfoByUserNameAndUserPassword(userName: string, userPassword: string) {
    return this.post(`${StringData.serviceUrl}/user/get/nameAndPassword`,
      { userName: userName, userPassword: userPassword } as IUserInfo).then((value0) => {
      console.log(`/user/get/nameAndPassword ${value0.toString()}`);
      return value0.toJSON();
    });
  }

  addUserInfo(userInfo: IUserInfo) {
    return this.post(`${StringData.serviceUrl}/user/add/user`, userInfo).then((value0) => {
      console.log(`/user/add/user ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  reviseUserInfo(userInfo: IUserInfo) {
    return this.post(`${StringData.serviceUrl}/user/revise/user`, userInfo).then((value0) => {
      console.log(`/user/revise/user ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  putQuestionInfo(questionInfo: IQuestionInfo) {
    return this.post(`${StringData.serviceUrl}/question/add/question`, questionInfo)
      .then((value0) => {
        console.log(`/question/add/question ${value0.toString()}`);
        const jsonValue = value0.toJSON();
        for (let i = 0; i < questionInfo.questionImage.length; ++i) {
          questionInfo.questionImage[i].questionId = jsonValue!["insertId"];
          this.putQuestionImageInfo(questionInfo.questionImage[i]);
        }
        return jsonValue;
      })
  }

  putQuestionImageInfo(questionImage: IQuestionImageInfo) {
    return this.post(`${StringData.serviceUrl}/questionImage/add/questionImage`, questionImage)
      .then((value0) => {
        console.log(`/questionImage/add/questionImage ${value0.toString()}`);
        return value0.toJSON();
      })
  }

  getQuestionInfoByUserId(userId: number) {
    return this.post(`${StringData.serviceUrl}/question/get/user`, { userId: userId } as IUserInfo)
      .then((value0) => {
        console.log(`/question/get/user ${value0.toString()}`);
        return value0.toJSON();
      })
  }

  getQuestionInfoByTitleLike(questionTitle: string) {
    return this.post(`${StringData.serviceUrl}/question/get/title`, { questionTitle: questionTitle } as IQuestionInfo)
      .then((value0) => {
        console.log(`/question/get/title ${value0.toString()}`);
        return value0.toJSON();
      })
  }

  getQuestionInfoByPage(pageSize: number, pageIndex: number) {
    return this.post(`${StringData.serviceUrl}/question/get/page`,
      { pageSize: pageSize, pageIndex: pageIndex } as IPageInfo).then((value0) => {
      console.log(`/question/get/page ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  getAnswerInfoByUserId(userId: number) {
    return this.post(`${StringData.serviceUrl}/answer/get/user`, { userId: userId } as IUserInfo).then((value0) => {
      console.log(`/answer/get/user ${value0.toString()}`);
      return value0.toJSON();
    })
  }

  putAnswerInfo(answerInfo: IAnswerInfo) {
    return this.post(`${StringData.serviceUrl}/answer/add/answer`, answerInfo).then((value0) => {
      console.log(`/answer/add/anser ${value0.toString()}`);
      const jsonValue = value0.toJSON();
      for (let i = 0; i < answerInfo.answerImage.length; ++i) {
        answerInfo.answerImage[i].answerId = jsonValue!["insertId"];
        this.putAnswerImageInfo(answerInfo.answerImage[i]);
      }
      return jsonValue;
    })
  }

  putAnswerImageInfo(answerImage: IAnswerImageInfo) {
    return this.post(`${StringData.serviceUrl}/answerImage/add/answerImage`, answerImage)
      .then((value0) => {
        console.log(`/answerImage/add/answerImage ${value0.toString()}`);
        return value0.toJSON();
      })
  }

  getAnswerInfoByQuestionId(questionId: number) {
    return this.post(`${StringData.serviceUrl}/answer/get/question`, { questionId: questionId } as IQuestionInfo)
      .then((value0) => {
        console.log(`/answer/get/question ${value0.toString()}`);
        return value0.toJSON();
      });
  }
}

export const networkUtils = new NetworkUtils();
