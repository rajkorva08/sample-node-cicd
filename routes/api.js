const express = require("express");
const router = express.Router();

// Example GET endpoint
router.get("/hello", (req, res) => {
  res.send("Hello, world!");
});

module.exports = router;
