import express from "express";
const app = express();
app.use(express.json());
let files = [];
app.get("/files", (req,res)=>res.json(files));
app.post("/files", (req,res)=>{
  const id = Date.now();
  files.push({id, name:`fichier-${id}`});
  res.json({uploaded:true,id});
});
app.listen(4002, ()=>console.log("file-service running on 4002"));
