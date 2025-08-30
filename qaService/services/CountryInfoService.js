import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";


class CountryInfoService extends BaseService {
    tableName = "countries";
    constructor() {
        super();
    }

    selectCountryInfoById(countryId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [countryId]);
    }
}

export default CountryInfoService;