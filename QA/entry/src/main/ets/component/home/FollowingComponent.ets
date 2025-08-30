import { PathName } from "../../pages/Index";
import { eventHubUtils } from "../../utils/event/EventHubUtils";
import { networkUtils } from "../../utils/network/NetworkUtils";
import { StringData } from "../data/StringData";
import { userInfo, UserInfo } from "../data/UserInfo";
import { UserHomeComponentParam } from "../UserHomeComponent";

@ComponentV2
struct FollowingComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local userInfoList: UserInfo[] = [];

  aboutToAppear(): void {
    eventHubUtils.subscribe(this.getUIContext().getHostContext()!, StringData.userLogin, () => {
      this.userInfoList = [];
      networkUtils.getUserInfoByFolloweeId(userInfo.id!).then((value0) => {
        for (let i = 0; i < (value0 as object[]).length; ++i) {
          const user = new UserInfo();
          user.jsonToInfo(value0![i]["follower"]);
          this.userInfoList.push(user);
        }
      });
    });
    eventHubUtils.subscribe(this.getUIContext().getHostContext()!, StringData.userFollow, () => {
      this.userInfoList = [];
      networkUtils.getUserInfoByFolloweeId(userInfo.id!).then((value0) => {
        for (let i = 0; i < (value0 as object[]).length; ++i) {
          const user = new UserInfo();
          user.jsonToInfo(value0![i]["follower"]);
          this.userInfoList.push(user);
        }
      });
    });
  }

  @Builder
  userItem(index: number) {
    Column() {
      Row({ space: 6 }) {
        Image(this.userInfoList[index].image)
          .width(60)
          .aspectRatio(1)
        Text(this.userInfoList[index].nickname ? this.userInfoList[index].nickname : this.userInfoList[index].name)
          .fontSize(24)
          .fontColor($r("app.color.user_font"))
      }
    }
    .width("100%")
    .padding(6)
    .border({width: 1, radius: 10, color: $r("app.color.theme")})
    .alignItems(HorizontalAlign.Start)
    .onClick(() => {
      this.pathStack.pushPath({
        name: PathName.UserHome,
        param: { userInfo: this.userInfoList[index] } as UserHomeComponentParam
      })
    })
  }

  build() {
    Column() {
      Scroll() {
        Column({space: 6}) {
          Repeat(this.userInfoList).each((item0) => {
            this.userItem(item0.index)
          })
        }
      }
      .layoutWeight(1)
    }
    .width("100%")
    .alignItems(HorizontalAlign.Start)
    .height("100%")
    .justifyContent(FlexAlign.Start)
  }
}

@Builder
export function followingComponent() {
  FollowingComponent()
}