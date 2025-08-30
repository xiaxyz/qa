import { default as express } from "express";
import serviceFactory from "../factory/ServiceFactory.js";

const router = express.Router();

router.post("/add/follow", async (req, res) => {
    console.log(`/follow/add/follow ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.followInfoService.addFollowInfo(req.body.followerInfo.userId, req.body.followeeInfo.userId);
    res.json(result);
});

router.post("/remove/follow", async (req, res) => {
    console.log(`/follow/remove/follow ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.followInfoService.removeFollowInfo(req.body.followerInfo.userId, req.body.followeeInfo.userId);
    res.json(result);
});

router.post("/get/followee", async (req, res) => {
    console.log(`/follow/get/followee ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.followInfoService.getFollowInfoByFolloweeId(req.body.followeeInfo.userId);
    res.json(result);
});

router.post("/get/follower", async (req, res) => {
    console.log(`/follow/get/follower ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.followInfoService.getFollowInfoByFollowerId(req.body.followerInfo.userId);
    res.json(result);
});

router.post("/get/followeeAndFollower", async (req, res) => {
    console.log(`/follow/get/followeeAndFollower ${JSON.stringify(req.body)}`);
    const result = await serviceFactory.followInfoService.getFollowInfoByFollowerIdAndFolloweeId(req.body.followerInfo.userId, req.body.followeeInfo.userId);
    res.json(result);
});

export default router;