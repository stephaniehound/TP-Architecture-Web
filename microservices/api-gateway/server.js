import express from "express";
import httpProxy from "express-http-proxy";
const app = express();
app.use("/auth", httpProxy("http://auth-service:4001"));
app.use("/files", httpProxy("http://file-service:4002"));
app.get("/health", (req,res)=>res.json({ok:true}));
app.listen(8080, ()=>console.log("api-gateway on 8080"));
