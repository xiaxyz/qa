import { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/add/question", async (req, res) => {
    console.log(`/question/add/question ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionInfoService.addQuestionInfo(req.body.questionTitle, req.body.questionDetails, req.body.userInfo.userId);
    res.json(result);
});

router.post("/get/user", async (req, res) => {
    console.log(`/question/get/user ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionInfoService.getQuestionInfoByUserId(req.body.userId);
    res.json(result);
});

router.post("/get/question", async (req, res) => {
    console.log(`/question/get/question ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionInfoService.getQuestionInfoById(req.body.questionId);
    res.json(result);
});

router.post("/get/page", async (req, res) => {
    console.log(`/question/get/page ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionInfoService.getQuestionInfoByPage(req.body.pageSize, req.body.pageIndex);
    res.json(result);
});

router.post("/get/title", async (req, res) => {
    console.log(`/question/get/title ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionInfoService.getQuestionInfoByTitleLike(req.body.questionTitle);
    res.json(result);
});

export default router;