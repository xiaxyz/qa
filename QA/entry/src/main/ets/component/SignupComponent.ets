import { networkUtils } from '../utils/network/NetworkUtils';
import { preferencesUtils } from '../utils/preferences/PreferencesUtils';
import { promptUtils } from '../utils/prompt/PromptUtils';
import { userInfo, UserInfo } from './data/UserInfo';

@ComponentV2
struct SignupComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local userInfo: UserInfo = new UserInfo();
  @Local confirmPassword: string = "";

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
  SignupInput() {
    Column() {
      Row() {
        Text($r("app.string.signup"))
          .fontSize(28)
          .fontColor($r("app.color.primary_font"))
      }
      .margin({ top: 36 })
      .width("100%")

      Column({ space: 6 }) {
        TextInput({ placeholder: $r("app.string.userName"), text: this.userInfo.name!! })
          .backgroundColor($r("app.color.start_window_background"))
          .border({ width: { bottom: 1 }, radius: 0 })
        TextInput({ placeholder: $r("app.string.userPassword"), text: this.userInfo.password!! })
          .type(InputType.Password)
          .backgroundColor($r("app.color.start_window_background"))
          .border({ width: { bottom: 1 }, radius: 0 })
        TextInput({ placeholder: $r("app.string.confirmPassword"), text: this.confirmPassword!! })
          .type(InputType.Password)
          .backgroundColor($r("app.color.start_window_background"))
          .border({ width: { bottom: 1 }, radius: 0 })
      }
      .margin({ top: 36 })
      Column() {
        Button($r("app.string.signup"))
          .width("100%")
          .backgroundColor($r("app.color.theme"))
          .fontColor($r("app.color.primary_font"))
          .onClick(() => {
            if (this.confirmPassword == this.userInfo.password) {
              networkUtils.addUserInfo(this.userInfo.getIUserInfo())
                .then((value0) => {
                  if (value0) {
                    userInfo.jsonToInfo(value0);
                    preferencesUtils.putUserInfo(this.getUIContext().getHostContext()!);
                    this.pathStack.pop();
                  }
                });
            } else {
              promptUtils.showToast(this.getUIContext(), $r("app.string.passwordInconsistency"));
            }
          })
      }
      .margin({ top: 36 })
    }
  }

  build() {
    NavDestination() {
      Column() {
        this.titleBar()
        this.SignupInput()
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}

@Builder
export function signupComponent() {
  SignupComponent()
}