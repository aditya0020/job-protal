import express from "express";
import jobRoutes from "./routes/job.js";
import cors from "cors";
import dotenv from "dotenv";

dotenv.config();

const app = express();

const allowedOrigins = [
  process.env.Frontend_Url || "http://localhost:3000",
  "http://localhost:3000",
].filter(Boolean);

app.use(cors({
  origin: allowedOrigins,
  credentials: true,
}));

app.use(express.json());

app.use("/api/job", jobRoutes);

export default app;
