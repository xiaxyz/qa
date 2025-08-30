@ObservedV2
export class CountryInfo {
  @Trace id?: number;
  @Trace name?: string;
  @Trace code?: string;

  constructor() {
  }

  getICountryInfo() {
    return { countryId: this.id, countryName: this.name, countryCode: this.code } as ICountryInfo;
  }

  jsonToInfo(value: object) {
    this.id = value["id"];
    this.name = value["country_name"];
    this.code = value["country_code"];
  }
}

export interface ICountryInfo {
  countryId: number;
  countryName: string;
  countryCode: string;
}