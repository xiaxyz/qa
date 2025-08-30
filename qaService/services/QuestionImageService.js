import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";


class QuestionImageService extends BaseService {
    tableName = "question_images";
    constructor() {
        super();
    }

    addQuestionImage(questionId, questionImage) {
        return this.insertQuestionImage({ question_id: questionId, question_image: questionImage });
    }

    getQuestionImageByQuestionId(questionId) {
        return this.selectQuestionImageByQuestionId(questionId);
    }

    selectQuestionImageByQuestionId(questionId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE question_id = ?`, [questionId]);
    }

    selectQuestionImageById(questionImageId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [questionImageId]);
    }

    insertQuestionImage(questionImage) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [questionImage]);
    }
}

export default QuestionImageService;