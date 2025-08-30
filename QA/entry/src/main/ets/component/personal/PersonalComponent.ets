import { PathName } from "../../pages/Index";
import { userInfo } from "../data/UserInfo";
import { ConfigurationConstant } from "@kit.AbilityKit";
import { ConfigurationInfo } from "../data/ConfigurationInfo";
import { preferencesUtils } from "../../utils/preferences/PreferencesUtils";
import { UserHomeComponentParam } from "../UserHomeComponent";
import { imageFileUtils } from "../../utils/file/ImageFileUtils";
import { networkUtils } from "../../utils/network/NetworkUtils";

@ComponentV2
struct PersonalComponent {
  @Consumer("pathStack") pathStack: NavPathStack = new NavPathStack();
  @Local inputNickname: boolean = false;

  @Builder
  toolBar() {
    Row() {
      Row({ space: 12 }) {
        Stack() {
          Image($r("app.media.scan"))
            .width(32)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
        }

        Stack() {
          Image($r("app.media.search"))
            .width(32)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
        }
        .onClick(() => {
          this.pathStack.pushPath({ name: PathName.Search });
        })

        Stack() {
          Image(ConfigurationInfo.instance().colorMode == ConfigurationConstant.ColorMode.COLOR_MODE_LIGHT ?
          $r("app.media.night_mode") : $r("app.media.daytime_mode"))
            .width(32)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
        }
        .onClick(() => {
          if (ConfigurationInfo.instance().colorMode == ConfigurationConstant.ColorMode.COLOR_MODE_LIGHT) {
            this.getUIContext()
              .getHostContext()?.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_DARK);
          } else if (ConfigurationInfo.instance().colorMode == ConfigurationConstant.ColorMode.COLOR_MODE_DARK) {

            this.getUIContext()
              .getHostContext()?.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_LIGHT);
          }
          preferencesUtils.putConfigurationInfo(this.getUIContext().getHostContext()!);
        })

        Stack() {
          Image($r("app.media.settings"))
            .width(32)
            .aspectRatio(1)
            .fillColor($r("app.color.svg_fill"))
        }
        .onClick(() => {
          this.pathStack.pushPath({ name: PathName.Settings });
        })
      }
    }
    .width("100%")
    .justifyContent(FlexAlign.End)
  }

  @Builder
  toLogin() {
    Row() {
      Row() {
        Text($r("app.string.clickToLogin"))
          .fontSize(24)
          .fontColor($r("app.color.primary_font"))
        Image($r("app.media.right"))
          .width(32)
          .aspectRatio(1)
          .fillColor($r("app.color.svg_fill"))
      }
      .onClick(() => {
        this.pathStack.pushPath({ name: PathName.Login });
      })
    }
    .width("100%")
  }

  @Builder
  userInfo() {
    Row() {
      Row({ space: 6 }) {
        Image(userInfo.image)
          .width(60)
          .aspectRatio(1)
          .onClick(() => {
            imageFileUtils.select(1)?.then((value0) => {
              if (value0.length != 0) {
                userInfo.image = value0[0];
                networkUtils.reviseUserInfo(userInfo.getIUserInfo());
              }
            })
          })
        Column({ space: 12 }) {
          if (this.inputNickname) {
            Row() {
              TextInput({ text: userInfo.nickname!! })
                .layoutWeight(1)
              Button($r("app.string.confirm"))
                .backgroundColor($r("app.color.theme"))
                .onClick(() => {
                  this.inputNickname = false;
                  networkUtils.reviseUserInfo(userInfo.getIUserInfo());
                })
            }
          } else {
            Text(userInfo.nickname ? userInfo.nickname : userInfo.name)
              .fontSize(24)
              .fontColor($r("app.color.user_font"))
              .onClick(() => {
                this.inputNickname = true;
              })
          }
          Row() {
            Text($r("app.string.clickViewProfile"))
              .fontSize(12)
              .fontColor($r("app.color.secondary_font"))
            Image($r("app.media.right"))
              .width(12)
              .aspectRatio(1)
              .fillColor($r("app.color.svg_fill"))
          }
          .onClick(() => {
            this.pathStack.pushPath({
              name: PathName.UserHome,
              param: { userInfo: userInfo } as UserHomeComponentParam
            })
          })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .layoutWeight(1)

      Button($r("app.string.creatorCenter"))
        .backgroundColor($r("app.color.primary_background"))
        .fontSize(16)
        .fontColor($r("app.color.secondary_font"))
        .border({ width: 1, color: $r("app.color.border") })
    }
    .width("100%")
    .justifyContent(FlexAlign.SpaceBetween)
  }

  build() {
    Column() {
      this.toolBar()
      Column() {
        if (userInfo.name) {
          this.userInfo()
        } else {
          this.toLogin()
        }
      }
      .margin({ top: 24 })
    }
    .height("100%")
    .width("100%")
    .padding({ left: 12, right: 12 })
  }
}

@Builder
export function personalComponent() {
  PersonalComponent()
}