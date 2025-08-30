import e, { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/add/questionImage", async (req, res) => {
    console.log(`/questionImage/add/questionImage ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionImageService.addQuestionImage(req.body.questionId, req.body.questionImage);
    res.json(result);
});

router.post("/get/questionImage", async (req, res) => {
    console.log(`/questionImage/get/questionImage ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.questionImageService.getQuestionImageByQuestionId(req.body.questionId);
    res.json(result);
});
export default router;