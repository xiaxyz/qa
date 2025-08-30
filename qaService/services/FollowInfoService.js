import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";
import UserInfoService from "./UserInfoService.js";


class FollowInfoService extends BaseService {
    tableName = "follows";
    constructor() {
        super();
    }

    async getFollowInfoByFollowerIdAndFolloweeId(followerId, followeeId) {
        const followInfo = await this.selectFollowInfoByFollowerIdAndFolloweeId(followerId, followeeId);
        if (followInfo.length != 0) {
            const userInfoService = new UserInfoService();
            const followeeInfo = await userInfoService.getUserInfoById(followInfo[0].followee_id);
            const followerInfo = await userInfoService.getUserInfoById(followInfo[0].follower_id);
            delete followInfo[0].followee_id;
            delete followInfo[0].follower_id;
            followInfo[0].followee = followeeInfo;
            followInfo[0].follower = followerInfo;
            return followInfo[0];
        } else {
            return null;
        }
    }

    async getFollowInfoByFolloweeId(followeeId) {
        const followInfo = await this.selectFollowInfoByFolloweeId(followeeId);
        const userInfoService = new UserInfoService();
        for (let i = 0; i < followInfo.length; i++) {
            const followeeInfo = await userInfoService.getUserInfoById(followInfo[i].followee_id);
            const followerInfo = await userInfoService.getUserInfoById(followInfo[i].follower_id);
            delete followInfo[i].followee_id;
            delete followInfo[i].follower_id;
            followInfo[i].followee = followeeInfo;
            followInfo[i].follower = followerInfo;
        }
        return followInfo;
    }

    async getFollowInfoByFollowerId(followerId) {
        const followInfo = await this.selectFollowInfoByFollowerId(followerId);
        const userInfoService = new UserInfoService();
        for (let i = 0; i < followInfo.length; i++) {
            const followeeInfo = await userInfoService.getUserInfoById(followInfo[i].followee_id);
            const followerInfo = await userInfoService.getUserInfoById(followInfo[i].follower_id);
            delete followInfo[i].followee_id;
            delete followInfo[i].follower_id;
            followInfo[i].followee = followeeInfo;
            followInfo[i].follower = followerInfo;
        }
        return followInfo;
    }

    async addFollowInfo(followerId, followeeId) {
        return await this.insertFollowInfo({followee_id: followeeId, follower_id: followerId});
    }

    async removeFollowInfo(followerId, followeeId) {
        return await this.deleteFollowInfo({followeeId: followeeId, followerId: followerId});
    }

    insertFollowInfo(followInfo) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [followInfo]);
    }

    deleteFollowInfo(followInfo) {
        return dbUtils.execute(`DELETE FROM ${this.tableName} WHERE follower_id = ? AND followee_id = ?`, [followInfo.followerId, followInfo.followeeId]);
    }

    selectFollowInfoByFollowerId(followerId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE follower_id = ?`, [followerId]);
    }

    selectFollowInfoByFolloweeId(followeeId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE followee_id = ?`, [followeeId]);
    }

    selectFollowInfoByFollowerIdAndFolloweeId(followerId, followeeId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE follower_id = ? AND followee_id = ?`, [followerId, followeeId]);
    }
}

export default FollowInfoService;