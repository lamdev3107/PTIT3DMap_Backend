import * as controllers from "../controllers/scene.controller.js";
import multer from "multer";

import express from "express";
import upload from "../utils/localUpload.js";
const router = express.Router();

router.post("/", upload.any(), controllers.createNewScene);
router.delete("/:id", controllers.deleteScene);
router.put("/:id", upload.any(), controllers.updateScene);
router.get("/:id", controllers.getScene);

export default router;
