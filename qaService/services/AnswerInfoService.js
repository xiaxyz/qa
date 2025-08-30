import dbUtils from "../utils/DBUtils.js";
import AnswerImageService from "./AnswerImageService.js";
import BaseService from "./BaseService.js";
import QuestionInfoService from "./QuestionInfoService.js";
import UserInfoService from "./UserInfoService.js";


class AnswerInfoService extends BaseService {
    tableName = "answers";
    constructor() {
        super();
    }

    async addAnswerInfo(answerContent, questionId, userId) {
        const questionDatetime = new Date().toISOString().slice(0, 19).replace('T', ' ');
        return await this.insertAnswerInfo({ answer_content: answerContent, answer_datetime: questionDatetime, question_id: questionId, user_id: userId });
    }

    async getAnswerInfoByQuestionId(questionId) {
        const answerInfo = await this.selectAnswerInfoByQuestionId(questionId);
        if (answerInfo.length != 0) {
            const questionInfoService = new QuestionInfoService();
            const questionInfo = await questionInfoService.getQuestionInfoById(answerInfo.question_id);
            const userInfoService = new UserInfoService();
            const answerImageService = new AnswerImageService();
            for (const value of answerInfo) {
                const userInfo = await userInfoService.getUserInfoById(value.user_id);
                userInfoService.clearSensitive(userInfo);
                const answerImages = await answerImageService.getAnswerImageByAnswerId(value.id);
                value.question = questionInfo;
                value.user = userInfo;
                value.answer_images = answerImages;
                delete value.question_id;
                delete value.user_id;
            }
            return answerInfo;
        } else {
            return null;
        }
    }

    async getAnswerInfoByUserId(userId) {
        const answerInfo = await this.selectAnswerInfoByUserId(userId);
        if (answerInfo.length != 0) {
            const questionInfoService = new QuestionInfoService();
            const userInfoService = new UserInfoService();
            const answerImageService = new AnswerImageService();
            for (const value of answerInfo) {
                const questionInfo = await questionInfoService.getQuestionInfoById(value.question_id);
                const userInfo = await userInfoService.getUserInfoById(value.user_id);
                userInfoService.clearSensitive(userInfo);
                const answerImages = await answerImageService.getAnswerImageByAnswerId(value.id);
                value.question = questionInfo;
                value.user = userInfo;
                value.answer_images = answerImages;
                delete value.question_id;
                delete value.user_id;
            }
            return answerInfo;
        } else {
            return null;
        }
    }

    selectAnswerInfoByQuestionId(questionId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE question_id = ?`, [questionId]);
    }

    selectAnswerInfoById(answerId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [answerId]);
    }

    selectAnswerInfoByUserId(userId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE user_id = ?`, [userId]);
    }

    insertAnswerInfo(answerInfo) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [answerInfo]);
    }
}

export default AnswerInfoService;