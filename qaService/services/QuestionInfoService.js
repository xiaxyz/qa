import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";
import QuestionImageService from "./QuestionImageService.js";
import UserInfoService from "./UserInfoService.js";


class QuestionInfoService extends BaseService {
    tableName = "questions";
    constructor() {
        super();
    }

    async addQuestionInfo(questionTitle, questionDetails, userId) {
        const questionDatetime = new Date().toISOString().slice(0, 19).replace('T', ' ');
        return await this.insertQuestionInfo({ question_title: questionTitle, question_details: questionDetails, question_datetime: questionDatetime, user_id: userId });
    }

    async getQuestionInfoByUserId(userId) {
        const questionInfo = await this.selectQuestionInfoByUserId(userId);
        if (questionInfo.length != 0) {
            const userInfoService = new UserInfoService();
            const userInfo = await userInfoService.getUserInfoById(userId);
            userInfoService.clearSensitive(userInfo);
            const questionImageService = new QuestionImageService();
            if (userInfo) {
                for (const value of questionInfo) {
                    value.user = userInfo;
                    const questionImages = await questionImageService.getQuestionImageByQuestionId(value.id);
                    value.question_images = questionImages;
                    delete value.user_id;
                }
            } else {
                for (const value of questionInfo) {
                    value.user = null;
                    delete value.user_id;
                }
            }
            return questionInfo;
        } else {
            return null;
        }
    }

    async getQuestionInfoByTitleLike(title) {
        const questionInfo = await this.selectQuestionInfoByTitleLike(title);
        if (questionInfo.length != 0) {
            const userInfoService = new UserInfoService();
            const questionImageService = new QuestionImageService();
            for (const value of questionInfo) {
                const userInfo = await userInfoService.getUserInfoById(value.user_id);
                userInfoService.clearSensitive(userInfo);
                const questionImage = await questionImageService.getQuestionImageByQuestionId(value.id);
                value.question_images = questionImage;
                if (userInfo) {
                    value.user = userInfo;
                } else {
                    value.user = null;
                }
                delete value.user_id;
            }
            return questionInfo;
        } else {
            return null;
        }
    }

    async getQuestionInfoById(questionId) {
        const questionInfo = await this.selectQuestionInfoById(questionId);
        if (questionInfo.length != 0) {
            const userInfoService = new UserInfoService();
            const userInfo = await userInfoService.getUserInfoById(questionInfo[0].user_id);
            userInfoService.clearSensitive(userInfo);
            const questionImageService = new QuestionImageService();
            const questionImages = await questionImageService.getQuestionImageByQuestionId(questionId);
            questionInfo[0].question_images = questionImages;
            if (userInfo) {
                questionInfo[0].user = userInfo;
            } else {
                questionInfo[0].user = null;
            }
            delete questionInfo[0].user_id;
            return questionInfo[0];
        } else {
            return null;
        }
    }

    async getQuestionInfoByPage(pageSize, pageIndex) {
        const questionInfo = await this.selectQuestionInfoByPage(pageSize, pageIndex);
        if (questionInfo.length != 0) {
            const userInfoService = new UserInfoService();
            const questionImageService = new QuestionImageService();
            for (const value of questionInfo) {
                const userInfo = await userInfoService.getUserInfoById(value.user_id);
                userInfoService.clearSensitive(userInfo);
                const questionImage = await questionImageService.getQuestionImageByQuestionId(value.id);
                value.question_images = questionImage;
                if (userInfo) {
                    value.user = userInfo;
                } else {
                    value.user = null;
                }
                delete value.user_id;
            }
            return questionInfo;
        } else {
            return null;
        }
    }

    selectQuestionInfoByPage(pageSize, pageIndex) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} LIMIT ? OFFSET ?`, [pageSize, pageIndex * pageSize]);
    }

    selectQuestionInfoByTitleLike(title) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE question_title LIKE ?`, [`%${title}%`]);
    }

    selectQuestionInfoById(questionId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [questionId]);
    }

    selectQuestionInfoByUserId(userId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_id = ?`, [userId]);
    }

    insertQuestionInfo(questionInfo) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [questionInfo]);
    }
}

export default QuestionInfoService;