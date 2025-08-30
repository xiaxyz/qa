import { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/get/nameAndPassword", async (req, res) => {
    console.log(`/user/get/nameAndPassword ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.userInfoService.getUserInfoByNamePassword(req.body.userName, req.body.userPassword);
    res.json(result);
});

router.post("/add/user", async (req, res) => {
    console.log(`/user/add/user ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.userInfoService.addUserInfo(req.body.userName, req.body.userPassword);
    res.json(result);
});

router.post("/revise/user", async (req, res) => {
    console.log(`/user/revise/user ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.userInfoService.reviseUserInfo(req.body);
    res.json(result);
});

export default router;