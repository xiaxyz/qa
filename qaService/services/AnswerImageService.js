import dbUtils from "../utils/DBUtils.js";
import BaseService from "./BaseService.js";


class AnswerImageService extends BaseService {
    tableName = "answer_images";
    constructor() {
        super();
    }

    addAnswerImage(answerId, answerImage) {
        return this.insertAnswerImage({ answer_id: answerId, answer_image: answerImage });
    }

    getAnswerImageByAnswerId(answerId) {
        return this.selectAnswerImageByAnswerId(answerId);
    }

    selectAnswerImageByAnswerId(answerId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE answer_id = ?`, [answerId]);
    }

    selectAnswerImageById(answerImageId) {
        return dbUtils.execute(`SELECT * FROM ${this.tableName} WHERE id = ?`, [answerImageId]);
    }

    insertAnswerImage(answerImage) {
        return dbUtils.execute(`INSERT INTO ${this.tableName} SET ?`, [answerImage]);
    }
}

export default AnswerImageService;