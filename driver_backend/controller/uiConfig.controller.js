const fs = require("fs");
const path = require("path");

exports.getUIConfig = async(req,res)=>{
    const filepath = path.join(__dirname,"../data/uiConfig.json");
    const rawData = fs.readFileSync(filepath);
    const configData = JSON.parse(rawData);

    res.status(200).json(configData);
}