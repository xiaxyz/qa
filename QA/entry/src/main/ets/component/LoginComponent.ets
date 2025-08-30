import { PathName } from "../pages/Index";
import { networkUtils } from "../utils/network/NetworkUtils";
import { preferencesUtils } from "../utils/preferences/PreferencesUtils";
import { promptUtils } from "../utils/prompt/PromptUtils";
import { userInfo, UserInfo } from "./data/UserInfo";

enum LoginType {
  sms,
  password
}

@ComponentV2
struct LoginComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local loginType: LoginType = LoginType.password;
  @Local userInfo: UserInfo = new UserInfo();

  @Builder
  titleBar() {
    Row() {
      Image($r("app.media.left"))
        .width(32)
        .fillColor($r("app.color.svg_fill"))
        .onClick(() => {
          this.pathStack.pop();
        })
      Text($r("app.string.help"))
        .fontSize(24)
        .fontColor($r("app.color.primary_font"))
    }
    .width("100%")
    .justifyContent(FlexAlign.SpaceBetween)
  }

  @Builder
  loginInput() {
    Column() {
      if (this.loginType == LoginType.sms) {
        Column() {
          Row() {
            Text($r("app.string.smsLogin"))
              .fontSize(28)
              .fontColor($r("app.color.primary_font"))
          }
          .margin({ top: 36 })
          .width("100%")
        }
      } else if (this.loginType == LoginType.password) {
        Column() {
          Row() {
            Text($r("app.string.passwordLogin"))
              .fontSize(28)
              .fontColor($r("app.color.primary_font"))
          }
          .margin({ top: 36 })
          .width("100%")

          Column({ space: 6 }) {
            TextInput({ placeholder: $r("app.string.userAccount"), text: this.userInfo.name!! })
              .backgroundColor($r("app.color.start_window_background"))
              .border({ width: { bottom: 1 }, radius: 0 })
            TextInput({ placeholder: $r("app.string.userPassword"), text: this.userInfo.password!! })
              .type(InputType.Password)
              .backgroundColor($r("app.color.start_window_background"))
              .border({ width: { bottom: 1 }, radius: 0 })
          }
          .margin({ top: 36 })

          Column({ space: 12 }) {
            Button($r("app.string.login"))
              .width("100%")
              .backgroundColor($r("app.color.theme"))
              .fontColor($r("app.color.primary_font"))
              .onClick(() => {
                networkUtils.getUserInfoByUserNameAndUserPassword(this.userInfo.name!, this.userInfo.password!)
                  .then((value0) => {
                    if (value0) {
                      userInfo.jsonToInfo(value0);
                      preferencesUtils.putUserInfo(this.getUIContext().getHostContext()!);
                      this.pathStack.pop();
                    } else {
                      promptUtils.showToast(this.getUIContext(), $r("app.string.loginFail"));
                    }
                  });
              })
            Button($r("app.string.signup"))
              .width("100%")
              .backgroundColor($r("app.color.secondary_background"))
              .fontColor($r("app.color.primary_font"))
              .onClick(() => {
                this.pathStack.pushPath({ name: PathName.Signup })
              })
          }
          .margin({ top: 36 })
        }
      }
    }
    .padding({ left: 6, right: 6 })
  }

  build() {
    NavDestination() {
      Column() {
        this.titleBar()
        this.loginInput()
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}

@Builder
export
function

loginComponent() {
  LoginComponent()
}