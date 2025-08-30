import { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/get/question", async (req, res) => {
    console.log(`/user/get/question ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.answerInfoService.getAnswerInfoByQuestionId(req.body.questionId);
    res.json(result);
});

router.post("/get/user", async (req, res) => {
    console.log(`/user/get/user ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.answerInfoService.getAnswerInfoByUserId(req.body.userId);
    res.json(result);
});

router.post("/add/answer", async (req, res) => {
    console.log(`/user/add/answer ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.answerInfoService.addAnswerInfo(req.body.answerContent, req.body.questionInfo.questionId, req.body.userInfo.userId);
    res.json(result);
})

export default router;