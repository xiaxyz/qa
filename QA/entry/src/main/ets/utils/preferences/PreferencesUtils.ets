import { preferences } from '@kit.ArkData';
import { ConfigurationInfo, IConfigurationInfo } from '../../component/data/ConfigurationInfo';
import { IUserInfo, userInfo } from '../../component/data/UserInfo';
import { ConfigurationConstant } from '@kit.AbilityKit';

class PreferencesUtils {
  gskv: boolean;

  constructor() {
    this.gskv = preferences.isStorageTypeSupported(preferences.StorageType.GSKV);
  }

  getConfigurationInfo(context: Context) {
    if (this.gskv) {
      return preferences.getPreferences(context, {
        name: "configurationInfo",
        storageType: preferences.StorageType.GSKV
      })
        .then((pref) => {
          let colorModePromise = pref.get("colorMode", undefined);
          return Promise.all([colorModePromise]).then((value0) => {
            return { colorMode: Number(value0) as ConfigurationConstant.ColorMode } as IConfigurationInfo;
          })
        });
    } else {
      console.log("not gskv");
      return null;
    }
  }

  putConfigurationInfo(context: Context) {

    if (this.gskv) {
      return preferences.getPreferences(context, {
        name: "configurationInfo",
        storageType: preferences.StorageType.GSKV
      })
        .then((pref) => {
          return pref.put("colorMode", ConfigurationInfo.instance().colorMode!)
        });
    } else {
      console.log("not gskv");
      return null;
    }
  }

  getUserInfo(context: Context) {
    if (this.gskv) {
      return preferences.getPreferences(context, {
        name: "userInfo",
        storageType: preferences.StorageType.GSKV
      })
        .then((pref) => {
          let userNamePromise = pref.get("name", undefined);
          let userPasswordPromise = pref.get("password", undefined);
          return Promise.all([userNamePromise, userPasswordPromise]).then((value0) => {
            return { userName: value0[0], userPassword: value0[1] } as IUserInfo;
          })
        });
    } else {
      console.log("not gskv");
      return null;
    }
  }

  putUserInfo(context: Context) {
    if (this.gskv) {
      preferences.getPreferences(context, {
        name: "userInfo",
        storageType: preferences.StorageType.GSKV
      })
        .then((pref) => {
          pref.put("name", userInfo.name);
          pref.put("password", userInfo.password);
        });
    } else {
      console.log("not gskv");
    }
  }

  deleteUserInfo(context: Context) {

    if (this.gskv) {
      preferences.getPreferences(context, {
        name: "userInfo",
        storageType: preferences.StorageType.GSKV
      })
        .then((pref) => {
          pref.delete("name");
          pref.delete("password");
        });
    } else {
      console.log("not gskv");
    }
  }
}

export const preferencesUtils = new PreferencesUtils();