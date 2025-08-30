import { AbilityConstant, Configuration, ConfigurationConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import { AvoidHeight } from '../component/data/AvoidHeight';
import { preferencesUtils } from '../utils/preferences/PreferencesUtils';
import { networkUtils } from '../utils/network/NetworkUtils';
import { userInfo } from '../component/data/UserInfo';
import { ConfigurationInfo } from '../component/data/ConfigurationInfo';
import { eventHubUtils } from '../utils/event/EventHubUtils';
import { StringData } from '../component/data/StringData';

const DOMAIN = 0x0000;


export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    this.context.getApplicationContext().setColorMode(ConfigurationConstant.ColorMode.COLOR_MODE_NOT_SET);
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onCreate');
    preferencesUtils.getConfigurationInfo(this.context)?.then((value0) => {
      this.context.getApplicationContext().setColorMode(value0.colorMode);
    })
    preferencesUtils.getUserInfo(this.context)?.then((value0) => {
      networkUtils.getUserInfoByUserNameAndUserPassword(value0.userName, value0.userPassword).then((value1) => {
        userInfo.jsonToInfo(value1!);
        eventHubUtils.emit(this.context, StringData.userLogin);
      });
    });
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    // Main window is created, set main page for this ability
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.getMainWindow().then((win) => {
      win.setWindowLayoutFullScreen(true);
      win.on("avoidAreaChange", (data) => {
        if (data.type == window.AvoidAreaType.TYPE_SYSTEM) {
          AvoidHeight.instance().system = data.area.topRect.height;
        } else if (data.type == window.AvoidAreaType.TYPE_NAVIGATION_INDICATOR) {
          AvoidHeight.instance().navigation = data.area.bottomRect.height;
        } else if (data.type == window.AvoidAreaType.TYPE_KEYBOARD) {
          AvoidHeight.instance().keyboard = data.area.bottomRect.height;
        }
      })
    })

    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err));
        return;
      }
      hilog.info(DOMAIN, 'testTag', 'Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    // Main window is destroyed, release UI related resources
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(DOMAIN, 'testTag', '%{public}s', 'Ability onBackground');
  }

  onConfigurationUpdate(newConfig: Configuration): void {
    ConfigurationInfo.instance().colorMode = newConfig.colorMode;
  }
}