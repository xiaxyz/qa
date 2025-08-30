import { ConfigurationConstant } from "@kit.AbilityKit";


@ObservedV2
export class ConfigurationInfo {
  @Trace private static configurationInfo = new ConfigurationInfo();
  @Trace colorMode?: ConfigurationConstant.ColorMode;

  private constructor() {
  }

  static instance() {
    return ConfigurationInfo.configurationInfo;
  }
}

export interface IConfigurationInfo {
  colorMode: ConfigurationConstant.ColorMode;
}
