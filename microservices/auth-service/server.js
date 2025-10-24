import express from "express";
const app = express();
app.use(express.json());
app.get("/login", (req,res)=>res.json({token:"fake-jwt-token"}));
app.listen(4001, ()=>console.log("auth-service running on 4001"));
