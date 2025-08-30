import { CountryInfo, ICountryInfo } from "./CountryInfo";

@ObservedV2
export class UserInfo {
  @Trace id?: number;
  @Trace name?: string;
  @Trace password?: string;
  @Trace email?: string;
  @Trace phone?: string;
  @Trace image?: string;
  @Trace datetime?: Date;
  @Trace countryInfo?: CountryInfo;
  @Trace nickname?: string;

  constructor() {
  }

  getIUserInfo() {
    return {
      userId: this.id,
      userName: this.name,
      userPassword: this.password,
      userEmail: this.email,
      userPhone: this.phone,
      userImage: this.image,
      userDatetime: this.datetime,
      userNickname: this.nickname,
      countryInfo: this.countryInfo?.getICountryInfo()
    } as IUserInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    this.name = value["user_name"];
    this.password = value["user_password"];
    this.email = value["user_email"];
    this.phone = value["user_phone"];
    this.image = value["user_image"];
    this.datetime = new Date(value["user_datetime"]);
    this.nickname = value["user_nickname"];
    if (value["country"]) {
      const country = new CountryInfo();
      country.jsonToInfo(value["country"]);
      this.countryInfo = country;
    }
  }

  clear() {
    userInfo.id = undefined;
    userInfo.name = undefined;
    userInfo.password = undefined;
    userInfo.email = undefined;
    userInfo.phone = undefined;
    userInfo.image = undefined;
    userInfo.countryInfo = undefined;
    userInfo.nickname = undefined;
  }
}

export const userInfo = new UserInfo();

export interface IUserInfo {
  userId: number;
  userName: string;
  userPassword: string;
  userEmail: string;
  userPhone: string;
  userImage: string;
  userDatetime: Date;
  userNickname: string;
  countryInfo: ICountryInfo;
}
