import { preferencesUtils } from '../utils/preferences/PreferencesUtils'
import { userInfo, UserInfo } from './data/UserInfo';

@ComponentV2
struct SettingsComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Builder
  titleBar() {
    Row() {
      Image($r("app.media.left"))
        .width(32)
        .fillColor($r("app.color.svg_fill"))
        .onClick(() => {
          this.pathStack.pop();
        })
    }
    .width("100%")
    .justifyContent(FlexAlign.SpaceBetween)
  }

  build() {
    NavDestination() {
      Column() {
        this.titleBar()
        Button($r("app.string.logout"))
          .backgroundColor($r("app.color.theme"))
          .onClick(() => {
            userInfo.clear();
            preferencesUtils.deleteUserInfo(this.getUIContext().getHostContext()!);
            this.pathStack.pop();
          })
      }
      .height("100%")
      .width("100%")
      .padding({ left: 12, right: 12 })
    }
    .hideTitleBar(true)
  }
}


@Builder
export function settingsComponent() {
  SettingsComponent()
}