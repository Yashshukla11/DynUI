const express = require("express");
const router = express.Router();
const { getUIConfig } = require("../controller/uiConfig.controller");


router.get("/uiConfig", getUIConfig);

module.exports = router;
