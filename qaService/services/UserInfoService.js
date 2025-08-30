import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";
import CountryInfoService from "./CountryInfoService.js";


class UserInfoService extends BaseService {
    tableName = "users";
    constructor() {
        super();
    }

    clearSensitive(userInfo) {
        if (userInfo) {
            userInfo.password = null;
        }
    }

    async addUserInfo(userName, userPassword) {
        const userDatetime = new Date().toISOString().slice(0, 19).replace('T', ' ');
        return await this.insertUserInfo({ user_name: userName, user_password: userPassword, user_datetime: userDatetime });
    }

    async reviseUserInfo(userInfo) {
        return await this.updateUserInfo({ id: userInfo.userId, user_name: userInfo.userName, user_password: userInfo.userPassword, user_image: userInfo.userImage, user_email: userInfo.userEmail, user_phone: userInfo.userPhone, user_nickname: userInfo.userNickname, country_id: userInfo.countryInfo.countryId });
    }

    async getUserInfoByNamePassword(userName, userPassword) {
        const userInfo = await this.selectUserInfoByNamePassword(userName, userPassword, false);
        if (userInfo.length != 0) {
            if (userInfo[0].country_id) {
                const countryService = new CountryInfoService();
                const countryInfo = await countryService.selectCountryInfoById(userInfo[0].country_id);
                userInfo[0].country = countryInfo[0];
                delete userInfo[0].country_id;
            } else {
                userInfo[0].country = null;
                delete userInfo[0].country_id;
            }
            return userInfo[0];
        } else {
            return null;
        }
    }

    async getUserInfoById(userId) {
        const userInfo = await this.selectUserInfoById(userId);
        if (userInfo.length != 0) {
            if (userInfo[0].country_id) {
                const countryService = new CountryInfoService();
                const countryInfo = await countryService.selectCountryInfoById(userInfo[0].country_id);
                userInfo[0].country = countryInfo[0];
                delete userInfo[0].country_id;
            } else {
                userInfo[0].country = null;
                delete userInfo[0].country_id;
            }
            return userInfo[0];
        } else {
            return null;
        }
    }

    insertUserInfo(userInfo) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [userInfo]);
    }

    updateUserInfo(userInfo) {
        console.log(userInfo);
        return dbUtils.execute(`UPDATE ${this.tableName} SET ? WHERE id = ?`, [userInfo, userInfo.id]);
    }

    selectUserInfoByNamePassword(userName, userPassword, isDel) {
        if (isDel) {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_name = ? AND user_password = ? AND is_del = ?`, [userName, userPassword, isDel]);
        } else {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_name = ? AND user_password = ?`, [userName, userPassword]);
        }
    }

    selectUserInfoByName(userName, isDel) {
        if (isDel) {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_name = ? AND is_del = ?`, [userName, isDel]);
        } else {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_name = ?`, [userName]);
        }
    }

    selectUserInfoById(userId, isDel) {
        if (isDel) {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ? AND is_del = ?`, [userId, isDel]);
        } else {
            return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [userId]);
        }
    }
}

export default UserInfoService;