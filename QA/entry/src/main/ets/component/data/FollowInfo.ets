import { IUserInfo, UserInfo } from "./UserInfo";

@ObservedV2
export class FollowInfo {
  @Trace id?: number;
  @Trace followeeInfo?: UserInfo;
  @Trace followerInfo?: UserInfo;

  constructor() {
  }

  getIFollowInfo() {
    return {
      followId: this.id,
      followeeInfo: this.followeeInfo?.getIUserInfo(),
      followerInfo: this.followerInfo?.getIUserInfo()
    } as IFollowInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    if (value["followee"]) {
      const followee = new UserInfo();
      followee.jsonToInfo(value["followee"]);
      this.followeeInfo = followee;
    }
    if (value["follower"]) {
      const follower = new UserInfo();
      follower.jsonToInfo(value["follower"]);
      this.followerInfo = follower;
    }
  }
}

export interface IFollowInfo {
  followId: number;
  followeeInfo: IUserInfo;
  followerInfo: IUserInfo;
}