import { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/add/answerImage", async (req, res) => {
    console.log(`/answerImage/add/answerImage ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.answerImageService.addAnswerImage(req.body.answerId, req.body.answerImage);
    res.json(result);
});

router.post("/get/answerImage", async (req, res) => {
    console.log(`/answerImage/get/answerImage ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.answerImageService.getAnswerImageByAnswerId(req.body.answerId);
    res.json(result);
});
export default router;