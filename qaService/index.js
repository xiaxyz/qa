import { default as express } from "express";
import { default as http } from "http";


const exp = express();
exp.use(express.json({ limit: "100mb" }));

const server = http.createServer(exp);
server.listen(7000, () => {
    console.log("Server is listening on port 7000");
});

exp.use("/user", (await import("./router/UserInfoRouter.js")).default);
exp.use("/question", (await import("./router/QuestionInfoRouter.js")).default);
exp.use("/answer", (await import("./router/AnswerInfoRouter.js")).default);
exp.use("/follow", (await import("./router/FollowInfoRouter.js")).default);
exp.use("/questionImage", (await import("./router/QuestionImageRouter.js")).default);
exp.use("/answerImage", (await import("./router/AnswerImageRouter.js")).default);
