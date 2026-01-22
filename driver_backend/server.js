const express = require("express");
const app = express();
const uiConfigRoute = require("./routes/uiConfig.route");

app.use(express.json());


app.use("/", uiConfigRoute);

const PORT = 3000;

app.listen(PORT, ()=>{
    console.log(`Server is running on port ${PORT}`);
});